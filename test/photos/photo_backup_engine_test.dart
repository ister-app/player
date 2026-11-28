import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:player/utils/photos/backup/DevicePhotoLibrary.dart';
import 'package:player/utils/photos/backup/PhotoBackupEngine.dart';
import 'package:player/utils/photos/backup/PhotoBackupIndex.dart';

import 'photo_upload_fakes.dart';

void main() {
  late FakeUploadServer server;
  late FakeDeviceLibrary phone;
  late PhotoBackupIndex index;

  PhotoBackupEngine engine({DateTime Function()? now}) => PhotoBackupEngine(
        api: server.api(backupToken: true),
        library: phone,
        index: index,
        deviceId: 'phone',
        now: now,
      );

  setUp(() {
    server = FakeUploadServer();
    phone = FakeDeviceLibrary();
    index = PhotoBackupIndex.memory();
  });

  test('a first run uploads everything; a second finds nothing to do', () async {
    phone
      ..add('1', 'IMG_1.jpg', [1, 1, 1])
      ..add('2', 'IMG_2.jpg', [2, 2, 2]);
    final first = await engine().run();
    expect(first.uploaded, 2);
    expect(first.remaining, 0);
    expect(server.completedNames, ['IMG_1.jpg', 'IMG_2.jpg']);

    server.requests.clear();
    final second = await engine().run();
    expect(second.uploaded, 0);
    expect(server.requests, isEmpty, reason: 'the index knows: no hashing, no request');
  });

  test('a reinstalled app confirms what the server has without sending it', () async {
    phone.add('1', 'IMG_1.jpg', [1, 1, 1]);
    await engine().run();
    // New install: the index is gone, the server still has the photo.
    index = PhotoBackupIndex.memory();
    server.requests.clear();

    final result = await engine().run();
    expect(result.uploaded, 0);
    expect(result.alreadyThere, 1);
    expect(server.requests, ['POST /check?token=backup-token']);
    expect(index.count, 1);
  });

  test('a live photo is two files, named so the server can pair them', () async {
    phone.add('1', 'IMG_7.HEIC', [7, 7], clip: ('IMG_7.MOV', [8, 8, 8]));
    final result = await engine().run();
    expect(result.uploaded, 2);
    expect(server.completedNames, ['IMG_7.HEIC', 'IMG_7.MOV']);
    expect(server.deviceAssets.keys, containsAll(['phone/1', 'phone/1#motion']));
  });

  test('a photo edited on the phone is backed up again', () async {
    phone.add('1', 'IMG_1.jpg', [1, 1, 1], modifiedSeconds: 10);
    await engine().run();
    phone.add('1', 'IMG_1.jpg', [1, 1, 1, 9], modifiedSeconds: 20);
    final result = await engine().run();
    expect(result.uploaded, 1);
    expect(server.stored, hasLength(2));
  });

  test('an item whose bytes are not on the device is counted as failed and stays pending', () async {
    phone
      ..add('1', 'IMG_1.jpg', [1])
      ..add('icloud', 'IMG_2.jpg', [2])
      ..unavailable.add('icloud');
    final result = await engine().run();
    expect(result.uploaded, 1);
    expect(result.failed, 1);
    expect(result.remaining, 1);
  });

  test('a run that is out of time stops, and the next one continues', () async {
    for (var i = 0; i < 45; i++) {
      phone.add('$i', 'IMG_$i.jpg', [i, i + 1]);
    }
    // The clock jumps past the budget after the first look at it.
    var looks = 0;
    final start = DateTime(2024);
    final result = await engine(now: () => looks++ < 3 ? start : start.add(const Duration(hours: 1)))
        .run(budget: const Duration(minutes: 8));
    expect(result.remaining, greaterThan(0));
    expect(result.uploaded, lessThan(45));

    final rest = await engine().run();
    expect(rest.remaining, 0);
    expect(server.stored, hasLength(45));
  });

  test('a run stops when it is told to', () async {
    for (var i = 0; i < 30; i++) {
      phone.add('$i', 'IMG_$i.jpg', [i]);
    }
    var asked = 0;
    final result = await engine().run(shouldStop: () => ++asked > 5);
    expect(result.remaining, greaterThan(0));
  });

  test('a server that is down fails the items and loses nothing', () async {
    phone.add('1', 'IMG_1.jpg', [1]);
    server.down = true;
    final result = await engine().run();
    expect(result.uploaded, 0);
    expect(result.failed, 1);
    expect(index.count, 0);
    server.down = false;
    expect((await engine().run()).uploaded, 1);
  });

  group('free up space', () {
    test('offers only what the server verifiably holds', () async {
      phone
        ..add('1', 'IMG_1.jpg', [1, 1, 1])
        ..add('2', 'IMG_2.jpg', [2, 2]);
      await engine().run();
      final freeable = await engine().freeable();
      expect(freeable.ids, unorderedEquals(['1', '2']));
      expect(freeable.bytes, 5);
    });

    test('a photo that is in the server\'s trash is not offered', () async {
      phone.add('1', 'IMG_1.jpg', [1, 1, 1]);
      await engine().run();
      server.trashed.add(shaOf([1, 1, 1]));
      expect((await engine().freeable()).ids, isEmpty);
    });

    test('a photo the server lost is not offered, whatever the index says', () async {
      phone.add('1', 'IMG_1.jpg', [1, 1, 1]);
      await engine().run();
      server.stored.clear();
      expect((await engine().freeable()).ids, isEmpty);
    });

    test('a photo edited since its backup is not offered', () async {
      phone.add('1', 'IMG_1.jpg', [1, 1, 1], modifiedSeconds: 10);
      await engine().run();
      phone.modified['1'] = 20; // edited; the edit is not on the server
      expect((await engine().freeable()).ids, isEmpty);
    });

    test('half a live photo is not a backup', () async {
      phone.add('1', 'IMG_7.HEIC', [7, 7], clip: ('IMG_7.MOV', [8, 8, 8]));
      await engine().run();
      server.trashed.add(shaOf([8, 8, 8])); // the clip went missing
      expect((await engine().freeable()).ids, isEmpty);
    });

    test('no answer from the server means nothing is offered', () async {
      phone.add('1', 'IMG_1.jpg', [1]);
      await engine().run();
      server.down = true;
      await expectLater(engine().freeable(), throwsA(anything));
    });
  });

  group('index', () {
    test('survives a restart through its file', () async {
      final dir = await Directory.systemTemp.createTemp('backup-index');
      addTearDown(() => dir.delete(recursive: true));
      final file = File('${dir.path}/index.json');
      const item = DevicePhoto(id: '1', modifiedSeconds: 5);
      final first = PhotoBackupIndex(file)..markDone(item, const [BackupPart(deviceAssetId: '1', sha256: 'abc', size: 3)]);
      await first.save();

      final second = PhotoBackupIndex(file);
      await second.load();
      expect(second.isDone(item), isTrue);
      expect(second.isDone(const DevicePhoto(id: '1', modifiedSeconds: 6)), isFalse);
      expect(second.doneAmong(const [item]).single.parts.single.sha256, 'abc');
    });

    test('a damaged file starts the index empty instead of failing the backup', () async {
      final dir = await Directory.systemTemp.createTemp('backup-index');
      addTearDown(() => dir.delete(recursive: true));
      final file = File('${dir.path}/index.json')..writeAsStringSync('{ not json');
      final index = PhotoBackupIndex(file);
      await index.load();
      expect(index.count, 0);
    });
  });
}
