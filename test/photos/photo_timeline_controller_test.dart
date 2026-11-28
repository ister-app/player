import 'package:flutter_test/flutter_test.dart';
import 'package:player/utils/photos/PhotoTimelineController.dart';

import 'photo_fakes.dart';

void main() {
  FakePhotoService service() => FakePhotoService([
        photo('may-2', '2024-05-20T10:00:00'),
        photo('may-1', '2024-05-01T12:00:00'),
        photo('apr-1', '2024-04-11T09:00:00'),
        photo('2019', '2019-03-01T09:00:00'),
      ]);

  test('loads the buckets and only the newest month', () async {
    final fake = service();
    final controller = PhotoTimelineController(serverName: 's', service: fake);
    await controller.load();

    expect([for (final b in controller.buckets) '${b.month}:${b.count}'], ['2024-05:2', '2024-04:1', '2019-03:1']);
    expect(controller.total, 4);
    expect(fake.monthRequests, ['2024-05'], reason: 'older months wait until they scroll into view');
    expect(controller.photos.map((p) => p.id), ['may-2', 'may-1']);
    expect(controller.photosOf('2019-03'), isNull);
  });

  test('a month is fetched once however often it is asked for', () async {
    final fake = service();
    final controller = PhotoTimelineController(serverName: 's', service: fake);
    await controller.load();
    await Future.wait([controller.ensureMonth('2024-04'), controller.ensureMonth('2024-04')]);
    await controller.ensureMonth('2024-04');
    expect(fake.monthRequests.where((m) => m == '2024-04'), hasLength(1));
    // Loaded months are flattened in timeline order, skipping what was not loaded.
    expect(controller.photos.map((p) => p.id), ['may-2', 'may-1', 'apr-1']);
  });

  test('a month that failed is marked and can be retried', () async {
    final fake = service()..failingMonths.add('2024-04');
    final controller = PhotoTimelineController(serverName: 's', service: fake);
    await controller.load();
    await controller.ensureMonth('2024-04');
    expect(controller.monthFailed('2024-04'), isTrue);
    expect(controller.photosOf('2024-04'), isNull);
    await controller.ensureMonth('2024-04');
    expect(controller.monthFailed('2024-04'), isFalse);
    expect(controller.photosOf('2024-04'), hasLength(1));
  });

  test('a failed bucket query is an error, not an empty library', () async {
    final fake = service()..failBuckets = true;
    final controller = PhotoTimelineController(serverName: 's', service: fake);
    await controller.load();
    expect(controller.error, isNotNull);
    expect(controller.loaded, isFalse);
    expect(controller.isEmpty, isFalse);
  });

  test('the count of a month follows the photos that really came back', () async {
    final fake = service();
    final controller = PhotoTimelineController(serverName: 's', service: fake);
    await controller.load();
    // Between the bucket query and the month query a photo was deleted elsewhere.
    fake.library = fake.library.where((p) => p.id != 'apr-1').toList();
    await controller.ensureMonth('2024-04');
    expect(controller.buckets.firstWhere((b) => b.month == '2024-04').count, 0);
  });

  test('removing photos shrinks the months and drops the empty ones', () async {
    final controller = PhotoTimelineController(serverName: 's', service: service());
    await controller.load();
    await controller.ensureMonth('2024-04');
    controller.toggleSelection('may-1');
    controller.removePhotos({'may-1', 'apr-1'});

    expect([for (final b in controller.buckets) '${b.month}:${b.count}'], ['2024-05:1', '2019-03:1']);
    expect(controller.photos.map((p) => p.id), ['may-2']);
    expect(controller.selection, isEmpty, reason: 'a removed photo cannot stay selected');
  });

  test('selecting a month toggles all of its photos', () async {
    final controller = PhotoTimelineController(serverName: 's', service: service());
    await controller.load();
    controller.selectMonth('2024-05');
    expect(controller.selection, {'may-2', 'may-1'});
    expect(controller.selecting, isTrue);
    controller.selectMonth('2024-05');
    expect(controller.selecting, isFalse);
  });

  test('a favourite is reflected at once', () async {
    final controller = PhotoTimelineController(serverName: 's', service: service());
    await controller.load();
    controller.setFavorite({'may-1'}, true);
    expect(controller.photos.firstWhere((p) => p.id == 'may-1').favorite, isTrue);
    expect(controller.photos.firstWhere((p) => p.id == 'may-2').favorite, isFalse);
  });

  test('the viewer nearing the end of a month loads the next one', () async {
    final fake = service();
    final controller = PhotoTimelineController(serverName: 's', service: fake);
    await controller.load();
    controller.ensureAround(1); // the last photo of May
    await pumpEventQueue();
    expect(fake.monthRequests, contains('2024-04'));
    expect(controller.photos.map((p) => p.id), ['may-2', 'may-1', 'apr-1']);
  });

  test('an answer that arrives after a refresh is ignored', () async {
    final fake = service();
    final controller = PhotoTimelineController(serverName: 's', service: fake);
    await controller.load();
    final stale = controller.ensureMonth('2024-04');
    final refresh = controller.refresh();
    await Future.wait([stale, refresh]);
    // The refresh threw the loaded months away; the stale April answer must
    // not have been written into the new list.
    expect(controller.photosOf('2024-04'), isNull);
    expect(controller.photosOf('2024-05'), hasLength(2));
  });

  test('disposing while a load is in flight does not notify a dead listener', () async {
    final controller = PhotoTimelineController(serverName: 's', service: service());
    final load = controller.load();
    controller.dispose();
    await load; // would throw "used after being disposed" without the guard
  });
}
