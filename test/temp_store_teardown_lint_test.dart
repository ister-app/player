import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// A test that points a `DownloadStore` at a temporary directory and deletes
/// that directory afterwards has to wait for the store's queued writes first.
///
/// The services write fire-and-forget; a write that is still on its way when
/// the directory goes fails with a `PathNotFoundException` nobody awaits, and
/// the test runner pins that on whichever test is running by then — a red run
/// that names an innocent test (queue_end_test, 2026-12-13). Nothing at the
/// call site shows the omission, hence this test.
void main() {
  test('tests that delete a DownloadStore root flush the store first', () {
    final offenders = <String>[];
    final files = Directory('test')
        .listSync(recursive: true)
        .whereType<File>()
        .where((f) => f.path.endsWith('_test.dart'));

    for (final file in files) {
      final source = file.readAsStringSync();
      if (!source.contains('DownloadStore(rootOverride:')) continue;
      if (!source.contains('.delete(recursive: true)')) continue;
      if (source.contains('flushAllForTest()') || source.contains('.flush')) {
        continue;
      }
      offenders.add(file.path);
    }

    expect(
      offenders,
      isEmpty,
      reason: 'call `await DownloadStore.flushAllForTest()` before deleting '
          'the temporary root',
    );
  });
}
