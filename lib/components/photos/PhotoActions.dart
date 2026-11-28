import 'package:material_ui/material_ui.dart';
import 'package:player/graphql/fragmentPhoto.graphql.dart';
import 'package:player/utils/photos/PhotoService.dart';

import 'PhotoAlbumSheets.dart';
import 'PhotoUi.dart';

/// The things that can be done to one or more photos, with their
/// confirmations and feedback, shared by the grid's selection bar and the
/// viewer. Each returns the ids it really changed (the server skips what the
/// caller may not touch), so the caller can update its own list.
class PhotoActions {
  PhotoActions({required this.serverName, PhotoService? service})
      : service = service ?? PhotoService.instance;

  final String serverName;
  final PhotoService service;

  Future<bool> setFavorite(BuildContext context, List<String> ids, bool favorite) async {
    try {
      await service.setFavorite(serverName, ids, favorite);
      return true;
    } catch (_) {
      if (context.mounted) showPhotoSnack(context, photoLoc(context).photosActionFailed);
      return false;
    }
  }

  /// Moves photos to the trash after a confirmation that says how long they
  /// can still be restored.
  Future<Set<String>> trash(BuildContext context, List<String> ids) async {
    final loc = photoLoc(context);
    int? days;
    try {
      days = (await service.config(serverName)).trashRetentionDays;
    } catch (_) {
      // The note is a courtesy; without it the question still stands.
    }
    if (!context.mounted) return const {};
    final confirmed = await confirmPhotoAction(
      context,
      title: loc.photosMoveToTrashConfirm(ids.length),
      body: days == null ? null : loc.photosTrashRetentionNote(days),
      confirmLabel: loc.photosMoveToTrash,
    );
    if (!confirmed) return const {};
    try {
      return (await service.trash(serverName, ids)).toSet();
    } catch (_) {
      if (context.mounted) showPhotoSnack(context, loc.photosActionFailed);
      return const {};
    }
  }

  Future<Set<String>> restore(BuildContext context, List<String> ids) async {
    try {
      return (await service.restore(serverName, ids)).toSet();
    } catch (_) {
      if (context.mounted) showPhotoSnack(context, photoLoc(context).photosActionFailed);
      return const {};
    }
  }

  /// Deletes trashed photos for good. Returns whether it went through; the
  /// photos are then gone from the trash list.
  Future<bool> deleteForever(BuildContext context, List<String> ids) async {
    final loc = photoLoc(context);
    final confirmed = await confirmPhotoAction(
      context,
      title: loc.photosDeleteForeverConfirm(ids.length),
      confirmLabel: loc.photosDeleteForever,
      destructive: true,
    );
    if (!confirmed) return false;
    try {
      await service.purge(serverName, ids);
      return true;
    } catch (_) {
      if (context.mounted) showPhotoSnack(context, loc.photosActionFailed);
      return false;
    }
  }

  Future<bool> emptyTrash(BuildContext context) async {
    final loc = photoLoc(context);
    final confirmed = await confirmPhotoAction(
      context,
      title: loc.photosEmptyTrash,
      body: loc.photosEmptyTrashConfirm,
      confirmLabel: loc.photosEmptyTrash,
      destructive: true,
    );
    if (!confirmed) return false;
    try {
      await service.purge(serverName);
      return true;
    } catch (_) {
      if (context.mounted) showPhotoSnack(context, loc.photosActionFailed);
      return false;
    }
  }

  Future<void> addToAlbum(BuildContext context, List<String> ids) async {
    final album = await showAddToAlbumSheet(context, serverName: serverName, photoIds: ids, service: service);
    if (album != null && context.mounted) {
      showPhotoSnack(context, '${photoLoc(context).photosAddToAlbum}: ${album.name}');
    }
  }

  Future<bool> removeFromAlbum(BuildContext context, String albumId, List<String> ids) async {
    try {
      await service.removeFromAlbum(serverName, albumId, ids);
      return true;
    } catch (_) {
      if (context.mounted) showPhotoSnack(context, photoLoc(context).photosActionFailed);
      return false;
    }
  }

  Future<void> setAlbumCover(BuildContext context, String albumId, Fragment$fragmentPhoto photo) async {
    try {
      await service.setAlbumCover(serverName, albumId, photo.id);
    } catch (_) {
      if (context.mounted) showPhotoSnack(context, photoLoc(context).photosActionFailed);
    }
  }
}
