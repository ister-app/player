import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:photo_manager/photo_manager.dart';

import '../PhotoUploadApi.dart';

/// An album of the device's photo library.
@immutable
class DeviceAlbum {
  const DeviceAlbum({required this.id, required this.name, required this.isAll});

  final String id;
  final String name;

  /// The album that holds everything ("Recents").
  final bool isAll;
}

/// One item of the device's photo library, as far as the backup cares.
@immutable
class DevicePhoto {
  const DevicePhoto({required this.id, required this.modifiedSeconds, this.createdAt});

  final String id;

  /// When the item last changed. An edited photo gets a new value, which is
  /// what makes the backup pick it up again — and what keeps "free up space"
  /// away from it until the edit is on the server too.
  final int modifiedSeconds;
  final DateTime? createdAt;
}

/// The device's photo library, behind an interface so the backup can be
/// tested without a phone.
abstract class DevicePhotoLibrary {
  /// Whether the app may read the library. With [request] the system dialog
  /// is shown when the user was never asked; a background run never asks.
  Future<bool> permitted({required bool request});

  Future<List<DeviceAlbum>> albums();

  /// Every item of the given albums (all of the library when empty), newest first.
  Future<List<DevicePhoto>> photos(List<String> albumIds);

  /// The file(s) behind an item: one for a photo or a video, two for a live
  /// photo (the still and its clip, which the server joins again by name).
  /// Empty when the bytes are not on the device (an iCloud original that
  /// cannot be fetched right now).
  Future<List<PhotoUploadSource>> sourcesOf(DevicePhoto photo);

  /// Asks the system to delete items; returns the ids that are gone. The OS
  /// shows its own confirmation, and on iOS they go to "Recently Deleted".
  Future<List<String>> delete(List<String> ids);
}

/// [DevicePhotoLibrary] on photo_manager (Android MediaStore, iOS PhotoKit).
class PhotoManagerLibrary implements DevicePhotoLibrary {
  // Location is asked for explicitly: without ACCESS_MEDIA_LOCATION Android
  // hands out files with the GPS tags stripped, and the server could never
  // put a backed-up photo on the map.
  static const _permission = PermissionRequestOption(
    androidPermission: AndroidPermission(type: RequestType.common, mediaLocation: true),
  );

  @override
  Future<bool> permitted({required bool request}) async {
    final state = request
        ? await PhotoManager.requestPermissionExtend(requestOption: _permission)
        : await PhotoManager.getPermissionState(requestOption: _permission);
    // A limited selection (iOS) is access too: what the user picked is backed up.
    return state.hasAccess;
  }

  @override
  Future<List<DeviceAlbum>> albums() async {
    final paths = await PhotoManager.getAssetPathList(type: RequestType.common);
    return [for (final path in paths) DeviceAlbum(id: path.id, name: path.name, isAll: path.isAll)];
  }

  @override
  Future<List<DevicePhoto>> photos(List<String> albumIds) async {
    final paths = await PhotoManager.getAssetPathList(type: RequestType.common);
    final chosen = albumIds.isEmpty
        ? paths.where((p) => p.isAll).toList()
        : paths.where((p) => albumIds.contains(p.id)).toList();
    final seen = <String>{};
    final result = <DevicePhoto>[];
    for (final path in chosen) {
      for (var page = 0;; page++) {
        final assets = await path.getAssetListPaged(page: page, size: 500);
        if (assets.isEmpty) break;
        for (final asset in assets) {
          if (asset.type != AssetType.image && asset.type != AssetType.video) continue;
          if (!seen.add(asset.id)) continue;
          result.add(DevicePhoto(
            id: asset.id,
            modifiedSeconds: asset.modifiedDateSecond ?? 0,
            createdAt: asset.createDateTime,
          ));
        }
        if (assets.length < 500) break;
      }
    }
    return result;
  }

  @override
  Future<List<PhotoUploadSource>> sourcesOf(DevicePhoto photo) async {
    final asset = await AssetEntity.fromId(photo.id);
    if (asset == null) return const [];
    final file = await asset.originFile;
    if (file == null) return const [];
    final name = _nameOf(await asset.titleAsync, file);
    final sources = [await _source(file, name, photo, photo.id)];
    if (asset.isLivePhoto) {
      final clip = await asset.originFileWithSubtype;
      // The clip takes the still's base name: that is how the two halves of an
      // exported live photo are named, and how the server pairs them.
      if (clip != null && clip.path != file.path) {
        final dot = name.lastIndexOf('.');
        final base = dot > 0 ? name.substring(0, dot) : name;
        final extension = clip.path.contains('.') ? clip.path.substring(clip.path.lastIndexOf('.')) : '.MOV';
        sources.add(await _source(clip, '$base$extension', photo, '${photo.id}#motion'));
      }
    }
    return sources;
  }

  static String _nameOf(String title, File file) {
    if (title.isNotEmpty && title.contains('.')) return title;
    final path = file.path;
    return path.substring(path.lastIndexOf(Platform.pathSeparator) + 1);
  }

  static Future<PhotoUploadSource> _source(File file, String name, DevicePhoto photo, String deviceAssetId) async {
    return PhotoUploadSource(
      name: name,
      size: await file.length(),
      openRead: file.openRead,
      takenAt: photo.createdAt,
      deviceAssetId: deviceAssetId,
    );
  }

  @override
  Future<List<String>> delete(List<String> ids) => PhotoManager.editor.deleteWithIds(ids);
}
