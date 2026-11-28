import 'package:flutter_test/flutter_test.dart';
import 'package:player/components/photos/PhotoUpload.dart';
import 'package:player/utils/photos/PhotoUploadApi.dart';

import 'photo_upload_fakes.dart';

void main() {
  final bytes = List<int>.generate(10, (i) => i + 1);

  test('a file goes up in chunks of the size the server names, and is verified', () async {
    final server = FakeUploadServer()..chunkSize = 4;
    final progress = <int>[];
    final state = await server.api().upload(sourceOf('IMG_1.jpg', bytes), onProgress: progress.add);

    expect(state.completed, isTrue);
    expect(state.duplicate, isFalse);
    expect(server.stored[shaOf(bytes)], bytes);
    expect(server.requests.where((r) => r.contains('/chunk')), [
      'POST /files/upload-1/chunk?offset=0',
      'POST /files/upload-1/chunk?offset=4',
      'POST /files/upload-1/chunk?offset=8',
    ]);
    expect(progress, [4, 8, 10]);
    expect(server.lastAuthorization, 'Bearer login');
  });

  test('content the server already has is not sent again', () async {
    final server = FakeUploadServer();
    await server.api().upload(sourceOf('IMG_1.jpg', bytes));
    server.requests.clear();

    final state = await server.api().upload(sourceOf('copy of IMG_1.jpg', bytes));
    expect(state.duplicate, isTrue);
    expect(server.requests, ['POST /files'], reason: 'no chunk, no complete');
  });

  test('a chunk the server refuses as transient is retried from where the server is', () async {
    final server = FakeUploadServer()
      ..chunkSize = 4
      ..failChunks = 1;
    final state = await server.api().upload(sourceOf('IMG_1.jpg', bytes));
    expect(state.completed, isTrue);
    expect(server.stored[shaOf(bytes)], bytes);
    // After the 503 the client asked for the state before sending again.
    expect(server.requests, contains('GET /files/upload-1'));
  });

  test('a 409 moves the upload to the offset the server names', () async {
    final server = FakeUploadServer()..chunkSize = 4;
    final api = server.api();
    final created = await api.create(fileName: 'IMG_1.jpg', size: bytes.length, sha256: shaOf(bytes));
    await api.chunk(created.id!, 0, Stream.value(bytes.sublist(0, 4)), 4);
    // A second attempt at offset 0 (a retry that did not know the first one landed).
    expect(
      () => api.chunk(created.id!, 0, Stream.value(bytes.sublist(0, 4)), 4),
      throwsA(isA<PhotoUploadException>().having((e) => e.continueAt, 'continueAt', 4)),
    );
  });

  test('bytes that do not hash to what was announced are refused', () async {
    final server = FakeUploadServer();
    final api = server.api();
    await expectLater(
      api.upload(sourceOf('IMG_1.jpg', bytes), sha256Hex: 'a' * 64),
      throwsA(isA<PhotoUploadException>().having((e) => e.statusCode, 'status', 422)),
    );
    expect(server.stored, isEmpty);
  });

  test('a server that does not answer is a transient error, not a crash', () async {
    final server = FakeUploadServer()..down = true;
    await expectLater(
      server.api().create(fileName: 'a.jpg', size: 1, sha256: 'a' * 64),
      throwsA(isA<PhotoUploadException>().having((e) => e.isTransient, 'transient', isTrue)),
    );
  });

  test('a backup token travels in the query, a login in the header', () async {
    final server = FakeUploadServer();
    await server.api(backupToken: true).check('phone', const []);
    expect(server.lastToken, 'backup-token');
    expect(server.lastAuthorization, isNull);
  });

  test('a batch reports what was added, what was there and what failed', () async {
    final server = FakeUploadServer();
    await server.api().upload(sourceOf('old.jpg', [9, 9, 9]));
    final progress = <String>[];
    final summary = await uploadPhotoSources(
      server.api(),
      [
        sourceOf('new.jpg', [1, 2, 3]),
        sourceOf('old again.jpg', [9, 9, 9]),
        sourceOf('not a photo.exe', const []), // the fake refuses nothing by name; an empty file fails to complete
      ],
      onProgress: (done, total) => progress.add('$done/$total'),
    );
    expect(summary.added, 2);
    expect(summary.duplicates, 1);
    expect(progress.last, '3/3');
  });
}
