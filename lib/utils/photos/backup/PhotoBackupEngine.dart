import 'package:flutter/foundation.dart';

import '../PhotoUploadApi.dart';
import 'DevicePhotoLibrary.dart';
import 'PhotoBackupIndex.dart';

@immutable
class PhotoBackupResult {
  const PhotoBackupResult({
    required this.uploaded,
    required this.alreadyThere,
    required this.failed,
    required this.remaining,
  });

  /// Files sent in this run.
  final int uploaded;

  /// Items the server turned out to have already.
  final int alreadyThere;
  final int failed;

  /// Items still to do: the run ran out of time, or they failed.
  final int remaining;
}

/// One pass of the backup: find what the index does not know, ask the server
/// which of that it already has, upload the rest, and write every success
/// down. It knows nothing of widgets, permissions, schedules or where its
/// collaborators come from, so the foreground service and the background task
/// run the very same code — and so does a test.
class PhotoBackupEngine {
  PhotoBackupEngine({
    required this.api,
    required this.library,
    required this.index,
    required this.deviceId,
    DateTime Function()? now,
  }) : _now = now ?? DateTime.now;

  final PhotoUploadApi api;
  final DevicePhotoLibrary library;
  final PhotoBackupIndex index;
  final String deviceId;
  final DateTime Function() _now;

  static const _batch = 20;

  /// [budget] bounds a background run (the OS grants minutes, not hours);
  /// what is left is picked up by the next one. [shouldStop] lets the caller
  /// end it early (Wi-Fi went away, the user switched the backup off).
  Future<PhotoBackupResult> run({
    List<String> albumIds = const [],
    Duration? budget,
    bool Function()? shouldStop,
    void Function(int done, int total)? onProgress,
  }) async {
    final deadline = budget == null ? null : _now().add(budget);
    final pending = (await library.photos(albumIds)).where((p) => !index.isDone(p)).toList();
    var uploaded = 0, alreadyThere = 0, failed = 0, handled = 0;
    onProgress?.call(0, pending.length);

    bool outOfTime() => (deadline != null && _now().isAfter(deadline)) || (shouldStop?.call() ?? false);

    for (var start = 0; start < pending.length && !outOfTime(); start += _batch) {
      final batch = pending.sublist(start, start + _batch > pending.length ? pending.length : start + _batch);
      // Hash first, then one question for the whole batch: a library that was
      // backed up before (a reinstall) is confirmed without sending a byte.
      final prepared = <({DevicePhoto photo, List<PhotoUploadSource> sources, List<String> hashes})>[];
      for (final photo in batch) {
        try {
          final sources = await library.sourcesOf(photo);
          if (sources.isEmpty) {
            failed++;
            continue;
          }
          prepared.add((
            photo: photo,
            sources: sources,
            hashes: [for (final source in sources) await PhotoUploadApi.hashOf(source)],
          ));
        } catch (_) {
          failed++;
        }
      }
      Set<String> known = const {};
      try {
        known = (await api.check(deviceId, [
          for (final item in prepared)
            for (var i = 0; i < item.sources.length; i++)
              (deviceAssetId: item.sources[i].deviceAssetId ?? item.photo.id, sha256: item.hashes[i]),
        ]))
            .toSet();
      } on PhotoUploadException {
        // Without the answer everything is simply offered for upload; the
        // server still refuses to store a duplicate.
      }
      for (final item in prepared) {
        if (outOfTime()) break;
        var ok = true;
        var sent = false;
        for (var i = 0; i < item.sources.length && ok; i++) {
          final source = item.sources[i];
          if (known.contains(source.deviceAssetId ?? item.photo.id)) continue;
          try {
            final state = await api.upload(source, deviceId: deviceId, sha256Hex: item.hashes[i]);
            if (!state.duplicate) {
              uploaded++;
              sent = true;
            }
          } on PhotoUploadException {
            ok = false;
          }
        }
        if (ok) {
          index.markDone(item.photo, [
            for (var i = 0; i < item.sources.length; i++)
              BackupPart(
                deviceAssetId: item.sources[i].deviceAssetId ?? item.photo.id,
                sha256: item.hashes[i],
                size: item.sources[i].size,
              ),
          ]);
          if (!sent) alreadyThere++;
        } else {
          failed++;
        }
        handled++;
        onProgress?.call(handled, pending.length);
      }
      await index.save();
    }
    final remaining = pending.where((p) => !index.isDone(p)).length;
    return PhotoBackupResult(uploaded: uploaded, alreadyThere: alreadyThere, failed: failed, remaining: remaining);
  }

  /// The items that may be removed from the device: backed up, unchanged
  /// since, and — asked right now — verifiably on the server with the hash
  /// that was sent. Returns their ids and total size.
  Future<({List<String> ids, int bytes})> freeable({List<String> albumIds = const []}) async {
    final candidates = index.doneAmong(await library.photos(albumIds));
    final safe = <String>{};
    final all = [for (final c in candidates) for (final part in c.parts) part.deviceAssetId];
    for (var start = 0; start < all.length; start += 500) {
      safe.addAll(await api.verify(deviceId, all.sublist(start, start + 500 > all.length ? all.length : start + 500)));
    }
    final ids = <String>[];
    var bytes = 0;
    for (final candidate in candidates) {
      // Every file of the item must be safe: half a live photo is not a backup.
      if (candidate.parts.isNotEmpty && candidate.parts.every((p) => safe.contains(p.deviceAssetId))) {
        ids.add(candidate.id);
        bytes += candidate.parts.fold(0, (sum, p) => sum + p.size);
      }
    }
    return (ids: ids, bytes: bytes);
  }
}
