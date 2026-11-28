import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:player/components/photos/PhotoViewerPage.dart';
import 'package:player/graphql/schema.graphql.dart';
import 'package:player/utils/LibrarySelectionNotifier.dart';
import 'package:player/utils/TabNavigationNotifier.dart';

import 'support/harness.dart';

/// The photo library against a real server: the timeline with its month
/// sections, the viewer, favourites, an album made and filled through the UI,
/// and the trash.
///
/// Needs a PHOTO library with photos in the deployment. A deployment without
/// one (a chart whose fixtures predate photos) skips the test rather than fail
/// it: what it would prove is not there to be proven.
/// [pumpUntil] for a condition that has to ask the server: keeps the frames
/// coming between the questions.
Future<void> _poll(
  WidgetTester tester,
  Future<bool> Function() check, {
  required String description,
  Duration timeout = const Duration(seconds: 30),
}) async {
  trace('waiting for $description');
  final deadline = DateTime.now().add(timeout);
  while (DateTime.now().isBefore(deadline)) {
    if (await check()) return;
    await pumpOrFail(tester, const Duration(milliseconds: 500));
  }
  fail('Timed out after $timeout waiting for $description');
}

Future<void> _back(WidgetTester tester) async {
  await tester.binding.handlePopRoute();
  await pumpOrFail(tester, const Duration(milliseconds: 400));
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('browse, view, favourite, collect in an album and trash photos', (tester) async {
    // Admin, because a freshly scanned photo folder belongs to nobody until an
    // admin says whose it is — the first thing this test does.
    await bootApp(tester, admin: true);
    await enterServerShell(tester);

    trace('photo config');
    final config = (await gqlRaw('{ photoConfig { available } }'))['photoConfig'] as Map;
    if (config['available'] != true) {
      markTestSkipped('This deployment has no photo library');
      return;
    }
    final libraries = ((await gqlRaw('{ libraries { id type } }'))['libraries'] as List).cast<Map>();
    final photoLibrary = libraries.firstWhere((l) => l['type'] == 'PHOTO');

    trace('assign the photo folders');
    await gqlRaw('mutation { scanLibraries }');
    final me = (await gqlRaw('{ me { id } }'))['me'] as Map;
    late List<Map> roots;
    await _poll(tester, () async {
      roots = ((await gqlRaw('{ photoRoots { id name photoCount } }'))['photoRoots'] as List).cast<Map>();
      return roots.any((r) => (r['photoCount'] as int) > 0);
    }, description: 'the scan to find the photo fixtures', timeout: const Duration(minutes: 2));
    if (!roots.any((r) => r['name'] == 'e2e')) {
      markTestSkipped('The photo fixtures (photos/e2e) are not in this deployment');
      return;
    }
    for (final root in roots) {
      if (root['name'] == 'e2e') {
        await gqlRaw('mutation(\$r: ID!, \$u: ID) { setPhotoRootOwner(rootId: \$r, userId: \$u) { id } }',
            variables: {'r': root['id'], 'u': me['id']});
      } else {
        await gqlRaw('mutation(\$r: ID!) { setPhotoRootOwner(rootId: \$r, visibleToAll: true) { id } }',
            variables: {'r': root['id']});
      }
    }

    trace('wait until every photo was read');
    late List<Map> mine;
    await _poll(tester, () async {
      mine = ((await gqlRaw('{ recentPhotos(limit: 50) { id kind hasPreview fileName takenAt favorite } }'))[
              'recentPhotos'] as List)
          .cast<Map>();
      // Six JPEGs, a HEIC and a video; the live photo's clip hides under its still.
      return mine.length == 8 &&
          mine.every((p) => p['hasPreview'] == true) &&
          mine.any((p) => p['kind'] == 'LIVE');
    }, description: 'eight processed photos, one of them a live photo', timeout: const Duration(minutes: 3));
    expect(mine.firstWhere((p) => p['fileName'] == 'IMG_0103.HEIC')['hasPreview'], isTrue,
        reason: 'the server decoded the HEIC');
    expect(mine.firstWhere((p) => p['fileName'] == 'holiday.mp4')['kind'], 'VIDEO');
    final may = mine.firstWhere((p) => p['fileName'] == 'IMG_0003.JPG');
    // Another photo of the same month: on screen without scrolling, whatever the window size.
    final second = mine.firstWhere((p) => p['fileName'] == 'IMG_0002.JPG');
    // Leave the fixtures as they were found, whatever an earlier run left behind.
    await gqlRaw('mutation(\$i: [ID!]!) { setPhotoFavorite(ids: \$i, favorite: false) }',
        variables: {'i': [for (final p in mine) p['id']]});

    trace('open the photo library');
    pendingLibrarySelection.value = PendingLibrarySelection(
      serverName: testServer,
      libraryId: photoLibrary['id'] as String,
      libraryType: Enum$LibraryType.PHOTO,
    );
    tabNavigationNotifier.value = ServerTab.library;
    await pumpUntilFound(tester, find.byKey(const ValueKey('photo-timeline')));
    await pumpUntilFound(tester, find.byKey(const ValueKey('photo-month-2024-05')));
    final mayTile = find.byKey(ValueKey('photo-tile-${may['id']}'));
    await pumpUntilFound(tester, mayTile);

    trace('open a photo in the viewer and make it a favourite');
    await tester.tap(mayTile);
    await pumpUntilFound(tester, find.byType(PhotoViewerPage));
    await pumpUntilFound(tester, find.byKey(const ValueKey('photo-viewer-date')));
    // Let the preview arrive, as a user would see it.
    await pumpOrFail(tester, const Duration(seconds: 2));
    await tester.tap(find.byKey(const ValueKey('photo-viewer-favorite')));
    await _poll(tester, () async {
      final photo = (await gqlRaw('query(\$i: ID!) { photo(id: \$i) { favorite } }', variables: {'i': may['id']}))['photo'];
      return (photo as Map)['favorite'] == true;
    }, description: 'the favourite to reach the server');

    trace('info sheet');
    await tester.tap(find.byKey(const ValueKey('photo-viewer-info')));
    await pumpUntilFound(tester, find.textContaining('IMG_0003.JPG'));
    expect(find.textContaining('Canon'), findsWidgets, reason: 'the camera from the EXIF data');
    // The system back gesture, as on Android and a TV remote: first the
    // sheet, then the viewer.
    await _back(tester);
    await pumpUntil(tester, () => find.textContaining('IMG_0003.JPG').evaluate().isEmpty,
        description: 'the info sheet to close');
    await _back(tester);
    await pumpUntil(tester, () => find.byType(PhotoViewerPage).evaluate().isEmpty,
        description: 'the viewer to close');
    await pumpUntilFound(tester, find.byKey(const ValueKey('photo-timeline')));

    trace('select a photo and put it in a new album');
    await tester.longPress(mayTile);
    await pumpUntilFound(tester, find.byKey(const ValueKey('photo-selection-bar')));
    await tester.tap(find.byKey(const ValueKey('photo-action-album')));
    await pumpUntilFound(tester, find.byKey(const ValueKey('photo-add-new-album')));
    await tester.tap(find.byKey(const ValueKey('photo-add-new-album')));
    await pumpUntilFound(tester, find.byKey(const ValueKey('photo-album-name')));
    final albumName = 'E2E album ${DateTime.now().millisecondsSinceEpoch}';
    await tester.enterText(find.byKey(const ValueKey('photo-album-name')), albumName);
    await tester.tap(find.byKey(const ValueKey('photo-album-name-ok')));
    late Map album;
    await _poll(tester, () async {
      final albums = ((await gqlRaw('{ photoAlbums { id name photoCount } }'))['photoAlbums'] as List).cast<Map>();
      final found = albums.where((a) => a['name'] == albumName);
      if (found.isEmpty || found.first['photoCount'] != 1) return false;
      album = found.first;
      return true;
    }, description: 'the album with its one photo on the server');

    trace('the album shows on the albums tab');
    // The sheet is still sliding away when the server already has the album;
    // a tap during that transition goes nowhere.
    await pumpUntil(tester, () => find.byKey(const ValueKey('photo-add-new-album')).evaluate().isEmpty,
        description: 'the add-to-album sheet to close');
    await pumpOrFail(tester, const Duration(milliseconds: 600));
    await tester.tap(find.byKey(const ValueKey('photo-tab-albums')));
    await pumpUntilFound(tester, find.byKey(ValueKey('photo-album-${album['id']}')));
    // The tab view is still sliding in; a tap aimed at a moving card misses.
    await pumpOrFail(tester, const Duration(milliseconds: 800));
    await tester.tap(find.byKey(ValueKey('photo-album-${album['id']}')));
    await pumpUntilFound(tester, find.byKey(const ValueKey('photo-album-title')));
    await pumpUntilFound(tester, mayTile);
    await _back(tester);
    await pumpUntil(tester, () => find.byKey(const ValueKey('photo-album-title')).evaluate().isEmpty,
        description: 'the album page to close');
    await pumpUntilFound(tester, find.byKey(const ValueKey('photo-tab-timeline')));
    await tester.tap(find.byKey(const ValueKey('photo-tab-timeline')));
    await pumpUntilFound(tester, find.byKey(const ValueKey('photo-timeline')));
    await pumpOrFail(tester, const Duration(milliseconds: 800));

    trace('trash a photo; it leaves the timeline and can be restored');
    final secondTile = find.byKey(ValueKey('photo-tile-${second['id']}'));
    await pumpUntilFound(tester, secondTile);
    await tester.longPress(secondTile);
    await pumpUntilFound(tester, find.byKey(const ValueKey('photo-action-trash')));
    await tester.tap(find.byKey(const ValueKey('photo-action-trash')));
    await pumpUntilFound(tester, find.byKey(const ValueKey('photo-confirm')));
    await tester.tap(find.byKey(const ValueKey('photo-confirm')));
    await pumpUntil(tester, () => secondTile.evaluate().isEmpty, description: 'the trashed photo to leave the grid');
    final trash = ((await gqlRaw('{ recentPhotos(filter: {scope: TRASH}) { id } }'))['recentPhotos'] as List).cast<Map>();
    expect(trash.map((p) => p['id']), contains(second['id']));

    trace('clean up: restore, unfavourite, delete the album');
    await gqlRaw('mutation(\$i: [ID!]!) { restorePhotos(ids: \$i) }', variables: {'i': [second['id']]});
    await gqlRaw('mutation(\$i: [ID!]!) { setPhotoFavorite(ids: \$i, favorite: false) }', variables: {'i': [may['id']]});
    await gqlRaw('mutation(\$i: ID!) { deletePhotoAlbum(id: \$i) }', variables: {'i': album['id']});
  });
}
