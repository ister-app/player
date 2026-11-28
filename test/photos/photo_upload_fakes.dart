import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:player/utils/photos/PhotoUploadApi.dart';
import 'package:player/utils/photos/backup/DevicePhotoLibrary.dart';

/// The server side of `/photo-upload`, in memory, behaving like the real one
/// where the client depends on it: content is identified by its SHA-256, a
/// chunk at the wrong offset is a 409 that names the right one, and
/// completing verifies the hash.
class FakeUploadServer {
  int chunkSize = 4;

  /// sha256 → bytes of everything that was completed.
  final Map<String, List<int>> stored = {};

  /// sha256 of content that is in the trash.
  final Set<String> trashed = {};

  /// "deviceId/deviceAssetId" → sha256.
  final Map<String, String> deviceAssets = {};
  final Map<String, ({String sha256, int size, List<int> bytes, String name})> _uploads = {};

  /// The file names of completed uploads, in order.
  final List<String> completedNames = [];
  final List<String> requests = [];

  /// Fail this many chunk requests with a 503 before accepting again.
  int failChunks = 0;

  /// Drop this many bytes from the next chunk, as a connection that broke off would.
  int truncateNextChunk = 0;
  bool down = false;
  String? lastToken;
  String? lastAuthorization;

  http.Client get client => MockClient(_handle);

  PhotoUploadApi api({bool backupToken = false}) => PhotoUploadApi(
        nodeUrl: 'http://node',
        auth: backupToken
            ? PhotoUploadAuth.backupToken('backup-token')
            : PhotoUploadAuth.bearer(() async => 'Bearer login'),
        client: client,
      );

  Future<http.Response> _handle(http.Request request) async {
    final path = request.url.path.replaceFirst('/photo-upload', '');
    requests.add('${request.method} $path${request.url.query.isEmpty ? '' : '?${request.url.query}'}');
    lastToken = request.url.queryParameters['token'];
    lastAuthorization = request.headers['Authorization'];
    if (down) throw http.ClientException('connection refused');
    Map<String, dynamic> body() => (jsonDecode(request.body) as Map).cast<String, dynamic>();
    http.Response json(Object value, [int status = 200]) =>
        http.Response(jsonEncode(value), status, headers: {'content-type': 'application/json'});

    if (path == '/token') return json({'token': 'backup-token'});
    if (path == '/check') {
      final input = body();
      final device = input['deviceId'] as String;
      final done = <String>[];
      for (final item in (input['items'] as List).cast<Map<String, dynamic>>()) {
        final id = item['deviceAssetId'] as String, sha = item['sha256'] as String;
        if (deviceAssets['$device/$id'] == sha) {
          done.add(id);
        } else if (stored.containsKey(sha)) {
          deviceAssets['$device/$id'] = sha;
          done.add(id);
        }
      }
      return json({'done': done});
    }
    if (path == '/verify') {
      final input = body();
      final device = input['deviceId'] as String;
      return json({
        'safe': [
          for (final id in (input['deviceAssetIds'] as List).cast<String>())
            if (stored.containsKey(deviceAssets['$device/$id']) && !trashed.contains(deviceAssets['$device/$id'])) id,
        ],
      });
    }
    if (path == '/files') {
      final input = body();
      final sha = input['sha256'] as String;
      final size = input['size'] as int;
      if (stored.containsKey(sha)) {
        _remember(input['deviceId'] as String?, input['deviceAssetId'] as String?, sha);
        return json({'id': null, 'status': 'COMPLETED', 'receivedBytes': size, 'size': size, 'chunkSize': chunkSize,
            'assetId': 'asset-$sha', 'duplicate': true});
      }
      final id = 'upload-${_uploads.length + 1}';
      _uploads[id] = (sha256: sha, size: size, bytes: <int>[], name: input['fileName'] as String);
      _pending[id] = (input['deviceId'] as String?, input['deviceAssetId'] as String?);
      return json(_state(id));
    }
    final match = RegExp(r'^/files/([^/]+)(/chunk|/complete)?$').firstMatch(path);
    if (match == null) return http.Response('not found', 404);
    final id = match.group(1)!;
    final upload = _uploads[id];
    if (upload == null) return json({'detail': 'No such upload'}, 404);
    switch (match.group(2)) {
      case '/chunk':
        if (failChunks > 0) {
          failChunks--;
          return json({'detail': 'Chunk broke off'}, 503);
        }
        final offset = int.parse(request.url.queryParameters['offset']!);
        if (offset != upload.bytes.length) return json(_state(id), 409);
        var bytes = request.bodyBytes;
        if (truncateNextChunk > 0) {
          // The connection broke off: nothing of the chunk counts.
          truncateNextChunk = 0;
          return json({'detail': 'Chunk broke off'}, 503);
        }
        if (bytes.length > chunkSize) bytes = Uint8List.sublistView(bytes, 0, chunkSize);
        upload.bytes.addAll(bytes);
        return json(_state(id));
      case '/complete':
        if (upload.bytes.length != upload.size) return json(_state(id), 409);
        if (sha256.convert(upload.bytes).toString() != upload.sha256) {
          return json({'detail': 'The uploaded bytes do not match the announced SHA-256'}, 422);
        }
        stored[upload.sha256] = List.of(upload.bytes);
        completedNames.add(upload.name);
        final pending = _pending[id];
        _remember(pending?.$1, pending?.$2, upload.sha256);
        return json({..._state(id), 'status': 'COMPLETED', 'assetId': 'asset-${upload.sha256}'});
      default:
        return json(_state(id));
    }
  }

  final Map<String, (String?, String?)> _pending = {};

  void _remember(String? deviceId, String? deviceAssetId, String sha) {
    if (deviceId != null && deviceAssetId != null) deviceAssets['$deviceId/$deviceAssetId'] = sha;
  }

  Map<String, dynamic> _state(String id) {
    final upload = _uploads[id]!;
    return {
      'id': id,
      'status': 'ACTIVE',
      'receivedBytes': upload.bytes.length,
      'size': upload.size,
      'chunkSize': chunkSize,
      'assetId': null,
      'duplicate': false,
    };
  }
}

PhotoUploadSource sourceOf(String name, List<int> bytes, {String? deviceAssetId, DateTime? takenAt}) => PhotoUploadSource(
      name: name,
      size: bytes.length,
      openRead: ([start, end]) => Stream.value(bytes.sublist(start ?? 0, end ?? bytes.length)),
      deviceAssetId: deviceAssetId,
      takenAt: takenAt,
    );

String shaOf(List<int> bytes) => sha256.convert(bytes).toString();

/// A phone's photo library in memory.
class FakeDeviceLibrary implements DevicePhotoLibrary {
  /// id → the files behind the item (two for a live photo).
  final Map<String, List<(String name, List<int> bytes)>> items = {};
  final Map<String, int> modified = {};
  final List<String> deleted = [];
  final Set<String> unavailable = {};
  bool granted = true;
  int permissionRequests = 0;

  void add(String id, String name, List<int> bytes, {int modifiedSeconds = 1, (String, List<int>)? clip}) {
    items[id] = [(name, bytes), ?clip];
    modified[id] = modifiedSeconds;
  }

  @override
  Future<bool> permitted({required bool request}) async {
    if (request) permissionRequests++;
    return granted;
  }

  @override
  Future<List<DeviceAlbum>> albums() async => const [
        DeviceAlbum(id: 'all', name: 'Recents', isAll: true),
        DeviceAlbum(id: 'camera', name: 'Camera', isAll: false),
      ];

  @override
  Future<List<DevicePhoto>> photos(List<String> albumIds) async => [
        for (final id in items.keys) DevicePhoto(id: id, modifiedSeconds: modified[id] ?? 0),
      ];

  @override
  Future<List<PhotoUploadSource>> sourcesOf(DevicePhoto photo) async {
    if (unavailable.contains(photo.id)) return const [];
    final files = items[photo.id] ?? const [];
    return [
      for (var i = 0; i < files.length; i++)
        sourceOf(files[i].$1, files[i].$2, deviceAssetId: i == 0 ? photo.id : '${photo.id}#motion'),
    ];
  }

  @override
  Future<List<String>> delete(List<String> ids) async {
    deleted.addAll(ids);
    ids.forEach(items.remove);
    return ids;
  }
}
