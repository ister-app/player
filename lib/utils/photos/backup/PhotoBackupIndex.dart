import 'dart:convert';
import 'dart:io';

import 'DevicePhotoLibrary.dart';

/// One uploaded file of a backed-up item.
class BackupPart {
  const BackupPart({required this.deviceAssetId, required this.sha256, required this.size});

  factory BackupPart.fromJson(Map<String, dynamic> json) => BackupPart(
        deviceAssetId: json['a'] as String,
        sha256: json['h'] as String,
        size: (json['s'] as num).toInt(),
      );

  final String deviceAssetId;
  final String sha256;
  final int size;

  Map<String, dynamic> toJson() => {'a': deviceAssetId, 'h': sha256, 's': size};
}

/// What this device has backed up, so a run only looks at what is new: per
/// item the modification time it had and the files that were sent for it.
///
/// It is a cache of the server's knowledge, never the source of truth: an item
/// missing here is simply hashed and checked again, and "free up space" asks
/// the server about every item before it deletes anything.
class PhotoBackupIndex {
  PhotoBackupIndex(this._file);

  final File? _file;
  final Map<String, ({int modified, List<BackupPart> parts})> _done = {};

  /// In memory only, for tests.
  factory PhotoBackupIndex.memory() => PhotoBackupIndex(null);

  Future<void> load() async {
    _done.clear();
    final file = _file;
    if (file == null || !await file.exists()) return;
    try {
      final json = (jsonDecode(await file.readAsString()) as Map).cast<String, dynamic>();
      for (final entry in json.entries) {
        final value = (entry.value as Map).cast<String, dynamic>();
        _done[entry.key] = (
          modified: (value['m'] as num).toInt(),
          parts: [for (final part in value['p'] as List) BackupPart.fromJson((part as Map).cast<String, dynamic>())],
        );
      }
    } catch (_) {
      // Unreadable: start empty. Everything is checked against the server again.
      _done.clear();
    }
  }

  Future<void> save() async {
    final file = _file;
    if (file == null) return;
    await file.parent.create(recursive: true);
    final part = File('${file.path}.part');
    await part.writeAsString(jsonEncode({
      for (final entry in _done.entries)
        entry.key: {'m': entry.value.modified, 'p': [for (final p in entry.value.parts) p.toJson()]},
    }), flush: true);
    await part.rename(file.path);
  }

  /// Backed up, and not changed on the device since.
  bool isDone(DevicePhoto photo) => _done[photo.id]?.modified == photo.modifiedSeconds;

  void markDone(DevicePhoto photo, List<BackupPart> parts) =>
      _done[photo.id] = (modified: photo.modifiedSeconds, parts: parts);

  void forget(Iterable<String> ids) => ids.forEach(_done.remove);

  int get count => _done.length;

  /// The backed-up items that still are on the device unchanged: the
  /// candidates for "free up space".
  List<({String id, List<BackupPart> parts})> doneAmong(Iterable<DevicePhoto> onDevice) => [
        for (final photo in onDevice)
          if (isDone(photo)) (id: photo.id, parts: _done[photo.id]!.parts),
      ];
}
