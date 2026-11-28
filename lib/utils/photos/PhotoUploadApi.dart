import 'dart:async';
import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

/// A refusal of the photo upload endpoints.
class PhotoUploadException implements Exception {
  PhotoUploadException(this.statusCode, this.message, {this.continueAt});

  /// 0 for a transport error (no answer at all).
  final int statusCode;
  final String message;

  /// With a 409: the offset the server wants the upload continued at.
  final int? continueAt;

  bool get isTransient => statusCode == 0 || statusCode == 429 || statusCode >= 500;

  @override
  String toString() => 'PhotoUploadException($statusCode): $message';
}

/// The state of one file's upload as the server reports it.
@immutable
class PhotoUploadState {
  const PhotoUploadState({
    required this.id,
    required this.status,
    required this.receivedBytes,
    required this.size,
    required this.chunkSize,
    required this.duplicate,
    this.assetId,
  });

  factory PhotoUploadState.fromJson(Map<String, dynamic> json) => PhotoUploadState(
        id: json['id'] as String?,
        status: json['status'] as String? ?? 'ACTIVE',
        receivedBytes: (json['receivedBytes'] as num?)?.toInt() ?? 0,
        size: (json['size'] as num?)?.toInt() ?? 0,
        chunkSize: (json['chunkSize'] as num?)?.toInt() ?? 8 * 1024 * 1024,
        duplicate: json['duplicate'] == true,
        assetId: json['assetId'] as String?,
      );

  /// Null when the content was already on the server ([duplicate]).
  final String? id;
  final String status;
  final int receivedBytes;
  final int size;
  final int chunkSize;
  final bool duplicate;
  final String? assetId;

  bool get completed => status == 'COMPLETED';
}

/// How a request proves who it is: the login's bearer token while the app is
/// in use, or a device's backup token when a backup runs in the background
/// (a login token lives minutes; a queued upload may run hours later).
class PhotoUploadAuth {
  PhotoUploadAuth.bearer(Future<String?> Function() authorizationHeader)
      : _bearer = authorizationHeader,
        _backupToken = null;

  PhotoUploadAuth.backupToken(String token)
      : _bearer = null,
        _backupToken = token;

  final Future<String?> Function()? _bearer;
  final String? _backupToken;

  Future<Map<String, String>> headers() async {
    final header = await _bearer?.call();
    return header == null ? const {} : {'Authorization': header};
  }

  Uri apply(Uri uri) {
    final token = _backupToken;
    if (token == null) return uri;
    return uri.replace(queryParameters: {...uri.queryParameters, 'token': token});
  }
}

/// One file to upload, wherever it comes from: a picked file, an item of the
/// camera roll. [openRead] must be able to start anywhere — that is what makes
/// an interrupted upload resumable.
@immutable
class PhotoUploadSource {
  const PhotoUploadSource({
    required this.name,
    required this.size,
    required this.openRead,
    this.takenAt,
    this.deviceAssetId,
  });

  final String name;
  final int size;
  final Stream<List<int>> Function([int? start, int? end]) openRead;

  /// When the photo was taken, as far as the device knows; decides the
  /// year/month folder it is filed in.
  final DateTime? takenAt;

  /// The id of the item in the device's photo library, for the backup's bookkeeping.
  final String? deviceAssetId;
}

/// Thin client for `/photo-upload` on the node that holds the photo library.
class PhotoUploadApi {
  PhotoUploadApi({required String nodeUrl, required this.auth, http.Client? client})
      : _base = nodeUrl.endsWith('/') ? nodeUrl.substring(0, nodeUrl.length - 1) : nodeUrl,
        _client = client ?? http.Client();

  final String _base;
  final PhotoUploadAuth auth;
  final http.Client _client;

  void close() => _client.close();

  Uri _uri(String path, [Map<String, String>? query]) =>
      auth.apply(Uri.parse('$_base/photo-upload$path').replace(queryParameters: query));

  Future<Map<String, dynamic>> _json(String method, String path,
      {Object? body, Map<String, String>? query}) async {
    final http.Response response;
    try {
      final headers = {...await auth.headers(), if (body != null) 'Content-Type': 'application/json'};
      final uri = _uri(path, query);
      response = method == 'GET'
          ? await _client.get(uri, headers: headers)
          : await _client.post(uri, headers: headers, body: body == null ? null : jsonEncode(body));
    } on PhotoUploadException {
      rethrow;
    } catch (e) {
      throw PhotoUploadException(0, e.toString());
    }
    return _decode(response.statusCode, response.body);
  }

  Map<String, dynamic> _decode(int status, String body) {
    Map<String, dynamic> json = const {};
    if (body.isNotEmpty) {
      try {
        final decoded = jsonDecode(body);
        if (decoded is Map) json = decoded.cast<String, dynamic>();
      } catch (_) {
        // not JSON (a proxy's error page); the status says enough
      }
    }
    if (status >= 200 && status < 300) return json;
    throw PhotoUploadException(
      status,
      (json['detail'] ?? json['message'] ?? 'HTTP $status').toString(),
      continueAt: status == 409 ? (json['receivedBytes'] as num?)?.toInt() : null,
    );
  }

  /// The backup token of this device. Needs [PhotoUploadAuth.bearer].
  Future<String> backupToken(String deviceId) async =>
      (await _json('POST', '/token', body: {'deviceId': deviceId}))['token'] as String;

  Future<PhotoUploadState> create({
    required String fileName,
    required int size,
    required String sha256,
    String? albumId,
    String? deviceId,
    String? deviceAssetId,
    DateTime? takenAt,
  }) async =>
      PhotoUploadState.fromJson(await _json('POST', '/files', body: {
        'fileName': fileName,
        'size': size,
        'sha256': sha256,
        'albumId': ?albumId,
        'deviceId': ?deviceId,
        'deviceAssetId': ?deviceAssetId,
        if (takenAt != null) 'takenAtEpochMs': takenAt.millisecondsSinceEpoch,
      }));

  Future<PhotoUploadState> chunk(String uploadId, int offset, Stream<List<int>> body, int length) async {
    final request = http.StreamedRequest('POST', _uri('/files/$uploadId/chunk', {'offset': '$offset'}))
      ..contentLength = length
      ..headers.addAll(await auth.headers())
      ..headers['Content-Type'] = 'application/octet-stream';
    try {
      // The sink is an EventSink, not a StreamConsumer: feed it by hand. A read
      // error ends the body, and the short request then fails as a broken chunk.
      body.listen(request.sink.add, onError: (Object _) => request.sink.close(), onDone: request.sink.close,
          cancelOnError: true);
      final response = await http.Response.fromStream(await _client.send(request));
      return PhotoUploadState.fromJson(_decode(response.statusCode, response.body));
    } on PhotoUploadException {
      rethrow;
    } catch (e) {
      throw PhotoUploadException(0, e.toString());
    }
  }

  Future<PhotoUploadState> complete(String uploadId) async =>
      PhotoUploadState.fromJson(await _json('POST', '/files/$uploadId/complete', body: const {}));

  Future<PhotoUploadState> state(String uploadId) async =>
      PhotoUploadState.fromJson(await _json('GET', '/files/$uploadId'));

  /// Which of a device's items need no upload; returns their device asset ids.
  Future<List<String>> check(String deviceId, List<({String deviceAssetId, String sha256})> items) async {
    final json = await _json('POST', '/check', body: {
      'deviceId': deviceId,
      'items': [for (final item in items) {'deviceAssetId': item.deviceAssetId, 'sha256': item.sha256}],
    });
    return [for (final id in (json['done'] as List? ?? const [])) id as String];
  }

  /// Which of a device's items are verifiably on the server and may be
  /// deleted from the device.
  Future<List<String>> verify(String deviceId, List<String> deviceAssetIds) async {
    final json = await _json('POST', '/verify', body: {'deviceId': deviceId, 'deviceAssetIds': deviceAssetIds});
    return [for (final id in (json['safe'] as List? ?? const [])) id as String];
  }

  /// Uploads one file from start to verified finish, resuming where the
  /// server says it is and retrying what is worth retrying. [sha256Hex] may
  /// be passed when the caller hashed the file already.
  Future<PhotoUploadState> upload(
    PhotoUploadSource source, {
    String? albumId,
    String? deviceId,
    String? sha256Hex,
    void Function(int sentBytes)? onProgress,
  }) async {
    final hash = sha256Hex ?? await hashOf(source);
    var state = await create(
      fileName: source.name,
      size: source.size,
      sha256: hash,
      albumId: albumId,
      deviceId: deviceId,
      deviceAssetId: source.deviceAssetId,
      takenAt: source.takenAt,
    );
    if (state.duplicate || state.completed) return state;
    final uploadId = state.id!;
    var offset = state.receivedBytes;
    var failures = 0;
    while (offset < source.size) {
      final length = (source.size - offset) < state.chunkSize ? source.size - offset : state.chunkSize;
      try {
        state = await chunk(uploadId, offset, source.openRead(offset, offset + length), length);
        offset = state.receivedBytes;
        failures = 0;
        onProgress?.call(offset);
      } on PhotoUploadException catch (e) {
        if (e.continueAt != null) {
          offset = e.continueAt!;
          continue;
        }
        if (!e.isTransient || ++failures > 4) rethrow;
        await Future<void>.delayed(Duration(seconds: 1 << failures));
        // What the server has is the truth after a broken chunk.
        offset = (await this.state(uploadId)).receivedBytes;
      }
    }
    return complete(uploadId);
  }

  /// The SHA-256 of a source's bytes, lower-case hex.
  static Future<String> hashOf(PhotoUploadSource source) async =>
      (await sha256.bind(source.openRead()).first).toString();
}
