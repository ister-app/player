import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:player/graphql/fragmentPhoto.graphql.dart';
import 'package:player/graphql/schema.graphql.dart';
import 'package:player/utils/LoggerService.dart';
import 'package:player/utils/download/DownloadStore.dart';
import 'package:player/utils/download/SafePath.dart';

import 'PhotoUrls.dart';

/// A photo kept on this device.
@immutable
class OfflinePhoto {
  const OfflinePhoto({required this.photo, required this.file});

  /// The photo as the server described it when it was saved.
  final Fragment$fragmentPhoto photo;

  /// The picture on disk (the server's preview: an upright JPEG).
  final File file;
}

/// Photos kept for offline viewing: per server a folder with one JPEG per
/// photo and a small manifest.
///
/// Deliberately not a `DownloadEntry` per photo: the download manifest is
/// rewritten whole on every change, which is fine for a hundred films and
/// hopeless for ten thousand photos. What is stored is the server's preview
/// (2048 px), not the original — enough for any screen, a tenth of the bytes,
/// and a format every platform shows (a HEIC original would not open on
/// Linux or Windows). Not available on web, like every other download.
class PhotoOfflineStore {
  PhotoOfflineStore._();

  static final PhotoOfflineStore instance = PhotoOfflineStore._();

  /// Bumped when something was saved or removed.
  final ValueNotifier<int> revision = ValueNotifier(0);

  /// Test seam: where the photos go, and how they are fetched.
  @visibleForTesting
  Directory? rootOverride;
  @visibleForTesting
  http.Client? clientOverride;

  Future<Directory> _dir(String serverName) async {
    final root = rootOverride ?? Directory('${(await getApplicationSupportDirectory()).path}/offline_photos');
    final dir = Directory('${root.path}/${DownloadStore.slug(serverName)}');
    await dir.create(recursive: true);
    return dir;
  }

  File _manifestFile(Directory dir) => File('${dir.path}/photos.json');

  Future<Map<String, dynamic>> _readManifest(Directory dir) async {
    final file = _manifestFile(dir);
    if (!await file.exists()) return {};
    try {
      return (jsonDecode(await file.readAsString()) as Map).cast<String, dynamic>();
    } catch (e) {
      LoggerService().logger.w('Unreadable offline photo manifest: $e');
      return {};
    }
  }

  Future<void> _writeManifest(Directory dir, Map<String, dynamic> manifest) async {
    final file = _manifestFile(dir);
    final part = File('${file.path}.part');
    await part.writeAsString(jsonEncode(manifest), flush: true);
    await part.rename(file.path);
  }

  /// Fetches the pictures of [photos] and remembers them. Returns how many
  /// are on the device afterwards (already saved ones count). A video keeps
  /// its still only; playing it offline is what a download of the file is for.
  Future<int> save(String serverName, List<Fragment$fragmentPhoto> photos) async {
    if (kIsWeb) return 0;
    final dir = await _dir(serverName);
    final manifest = await _readManifest(dir);
    final client = clientOverride ?? http.Client();
    var saved = 0;
    try {
      for (final photo in photos) {
        final name = '${photo.id}.jpg';
        if (!isSafeRelativePath(name)) continue;
        final target = File('${dir.path}/$name');
        if (manifest.containsKey(photo.id) && await target.exists()) {
          saved++;
          continue;
        }
        final url = PhotoUrls.thumb(photo, serverName);
        if (url == null) continue;
        try {
          // No width: the stored preview itself.
          final response = await client.get(Uri.parse(url));
          if (response.statusCode != 200 || response.bodyBytes.isEmpty) continue;
          final part = File('${target.path}.part');
          await part.writeAsBytes(response.bodyBytes, flush: true);
          await part.rename(target.path);
          manifest[photo.id] = photo.toJson();
          saved++;
        } catch (e) {
          LoggerService().logger.w('Could not keep photo ${photo.id} offline: $e');
        }
      }
      await _writeManifest(dir, manifest);
    } finally {
      if (clientOverride == null) client.close();
    }
    revision.value++;
    return saved;
  }

  /// The photos kept for [serverName], newest first.
  Future<List<OfflinePhoto>> list(String serverName) async {
    if (kIsWeb) return const [];
    final dir = await _dir(serverName);
    final manifest = await _readManifest(dir);
    final result = <OfflinePhoto>[];
    for (final entry in manifest.entries) {
      final file = File('${dir.path}/${entry.key}.jpg');
      if (!await file.exists()) continue;
      try {
        result.add(OfflinePhoto(
          photo: Fragment$fragmentPhoto.fromJson((entry.value as Map).cast<String, dynamic>()),
          file: file,
        ));
      } catch (_) {
        // Written by a build with another photo shape; the file is still there
        // but cannot be described, so it is left out rather than guessed at.
      }
    }
    result.sort((a, b) => b.photo.takenAt.compareTo(a.photo.takenAt));
    return result;
  }

  Future<void> remove(String serverName, Iterable<String> ids) async {
    if (kIsWeb) return;
    final dir = await _dir(serverName);
    final manifest = await _readManifest(dir);
    for (final id in ids) {
      manifest.remove(id);
      final file = File('${dir.path}/$id.jpg');
      if (isSafeRelativePath('$id.jpg') && await file.exists()) await file.delete();
    }
    await _writeManifest(dir, manifest);
    revision.value++;
  }

  /// Bytes on disk for [serverName].
  Future<int> sizeOf(String serverName) async {
    if (kIsWeb) return 0;
    final dir = await _dir(serverName);
    var total = 0;
    await for (final entity in dir.list()) {
      if (entity is File && entity.path.endsWith('.jpg')) total += await entity.length();
    }
    return total;
  }

  /// Whether a kind is one whose still is all that is kept.
  static bool keepsStillOnly(Enum$PhotoKind kind) => kind == Enum$PhotoKind.VIDEO;
}
