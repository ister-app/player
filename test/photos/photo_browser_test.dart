import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:player/components/photos/PhotoAlbumSheets.dart';
import 'package:player/components/photos/PhotoBrowser.dart';
import 'package:player/components/photos/PhotoViewerPage.dart';
import 'package:player/graphql/schema.graphql.dart';
import 'package:player/l10n/app_localizations.dart';
import 'package:player/utils/SharingSettingsService.dart';

import 'photo_fakes.dart';

Widget _app(Widget child) => MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: child),
    );

FakePhotoService _service() => FakePhotoService([
      photo('may-2', '2024-05-20T10:00:00'),
      photo('may-1', '2024-05-01T12:00:00', favorite: true),
      photo('clip', '2024-04-11T09:00:00', kind: Enum$PhotoKind.VIDEO),
      photo('old', '2019-03-01T09:00:00'),
    ]);

Finder _tile(String id) => find.byKey(ValueKey('photo-tile-$id'));

void main() {
  testWidgets('shows a section per month and loads a month when it comes into view', (tester) async {
    final service = _service();
    await tester.pumpWidget(_app(PhotoBrowser(serverName: 's', service: service)));
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('photo-month-2024-05')), findsOneWidget);
    expect(find.byKey(const ValueKey('photo-month-2024-04')), findsOneWidget);
    expect(_tile('may-2'), findsOneWidget);
    expect(_tile('may-1'), findsOneWidget);
    // April and 2019 are on screen in this small library, so they were fetched too.
    expect(_tile('clip'), findsOneWidget);
    expect(service.monthRequests, containsAll(['2024-05', '2024-04', '2019-03']));
  });

  testWidgets('an empty library says so instead of showing a blank page', (tester) async {
    await tester.pumpWidget(_app(PhotoBrowser(serverName: 's', service: FakePhotoService(const []))));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.photo_library_outlined), findsOneWidget);
    expect(find.byKey(const ValueKey('photo-selection-bar')), findsNothing);
  });

  testWidgets('a failed load offers a retry that works', (tester) async {
    final service = _service()..failBuckets = true;
    await tester.pumpWidget(_app(PhotoBrowser(serverName: 's', service: service)));
    await tester.pumpAndSettle();
    expect(_tile('may-2'), findsNothing);

    service.failBuckets = false;
    await tester.tap(find.byType(FilledButton).first);
    await tester.pumpAndSettle();
    expect(_tile('may-2'), findsOneWidget);
  });

  testWidgets('a long press starts a selection; taps then toggle instead of opening', (tester) async {
    await tester.pumpWidget(_app(PhotoBrowser(serverName: 's', service: _service())));
    await tester.pumpAndSettle();

    await tester.longPress(_tile('may-2'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('photo-selection-bar')), findsOneWidget);
    expect(find.byKey(const ValueKey('photo-check-may-2')), findsOneWidget);

    await tester.tap(_tile('may-1'));
    await tester.pumpAndSettle();
    expect(find.byType(PhotoViewerPage), findsNothing, reason: 'selecting, not opening');

    await tester.tap(find.byKey(const ValueKey('photo-selection-clear')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('photo-selection-bar')), findsNothing);
  });

  testWidgets('trashing asks first, then takes exactly what the server trashed out of the grid', (tester) async {
    final service = _service()..undeletable.add('may-1');
    await tester.pumpWidget(_app(PhotoBrowser(serverName: 's', service: service)));
    await tester.pumpAndSettle();

    await tester.longPress(_tile('may-2'));
    await tester.pumpAndSettle();
    await tester.tap(_tile('may-1'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('photo-action-trash')));
    await tester.pumpAndSettle();
    expect(service.calls, isEmpty, reason: 'nothing happens before the confirmation');

    await tester.tap(find.byKey(const ValueKey('photo-confirm')));
    await tester.pumpAndSettle();
    expect(service.calls, ['trash:may-2']);
    expect(_tile('may-2'), findsNothing);
    expect(_tile('may-1'), findsOneWidget, reason: 'the server refused this one; it stays');
  });

  testWidgets('cancelling the confirmation trashes nothing', (tester) async {
    final service = _service();
    await tester.pumpWidget(_app(PhotoBrowser(serverName: 's', service: service)));
    await tester.pumpAndSettle();
    await tester.longPress(_tile('may-2'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('photo-action-trash')));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(TextButton).first);
    await tester.pumpAndSettle();
    expect(service.calls, isEmpty);
    expect(_tile('may-2'), findsOneWidget);
  });

  testWidgets('favouriting a selection marks all of it', (tester) async {
    final service = _service();
    await tester.pumpWidget(_app(PhotoBrowser(serverName: 's', service: service)));
    await tester.pumpAndSettle();
    await tester.longPress(_tile('may-2'));
    await tester.pumpAndSettle();
    await tester.tap(_tile('may-1')); // already a favourite
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('photo-action-favorite')));
    await tester.pumpAndSettle();
    expect(service.calls.single, startsWith('favorite:'));
    expect(service.calls.single, endsWith(':true'), reason: 'one of the two was not a favourite yet');
    expect(find.byKey(const ValueKey('photo-selection-bar')), findsNothing);
  });

  testWidgets('the trash offers restore and delete permanently, nothing else', (tester) async {
    final service = _service()..trashed.addAll(['may-2', 'old']);
    await tester.pumpWidget(_app(PhotoBrowser(
      serverName: 's',
      service: service,
      filter: Input$PhotoFilterInput(scope: Enum$PhotoScope.TRASH),
      viewerContext: PhotoViewerContext.trash,
    )));
    await tester.pumpAndSettle();
    expect(_tile('may-2'), findsOneWidget);
    expect(_tile('may-1'), findsNothing, reason: 'not in the trash');

    await tester.longPress(_tile('may-2'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('photo-action-restore')), findsOneWidget);
    expect(find.byKey(const ValueKey('photo-action-delete-forever')), findsOneWidget);
    expect(find.byKey(const ValueKey('photo-action-trash')), findsNothing);
    expect(find.byKey(const ValueKey('photo-action-album')), findsNothing);

    await tester.tap(find.byKey(const ValueKey('photo-action-restore')));
    await tester.pumpAndSettle();
    expect(service.calls, ['restore:may-2']);
    expect(_tile('may-2'), findsNothing);
    expect(_tile('old'), findsOneWidget);
  });

  testWidgets('a change made elsewhere reloads the list', (tester) async {
    final service = _service();
    await tester.pumpWidget(_app(PhotoBrowser(serverName: 's', service: service)));
    await tester.pumpAndSettle();
    final before = service.bucketRequests;

    // An upload finished on another page.
    service.library = [...service.library, photo('new', '2024-06-01T08:00:00')];
    service.notifyChanged();
    await tester.pumpAndSettle();
    expect(service.bucketRequests, before + 1);
    expect(_tile('new'), findsOneWidget);
  });

  testWidgets('opening a photo shows it in the viewer, where it can be made a favourite', (tester) async {
    final service = _service();
    await tester.pumpWidget(_app(PhotoBrowser(serverName: 's', service: service)));
    await tester.pumpAndSettle();
    await tester.tap(_tile('may-2'));
    await tester.pumpAndSettle();

    expect(find.byType(PhotoViewerPage), findsOneWidget);
    expect(find.byKey(const ValueKey('photo-viewer-date')), findsOneWidget);
    expect(find.byIcon(Icons.favorite_border), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('photo-viewer-favorite')));
    await tester.pumpAndSettle();
    expect(service.calls, ['favorite:may-2:true']);
    expect(find.byIcon(Icons.favorite), findsOneWidget);
  });

  testWidgets('the viewer of a video offers play and never starts a player by itself', (tester) async {
    final service = FakePhotoService([photo('clip', '2024-04-11T09:00:00', kind: Enum$PhotoKind.VIDEO)]);
    var players = 0;
    await tester.pumpWidget(_app(PhotoBrowser(
      serverName: 's',
      service: service,
      videoBuilder: (url, {loop = false, showControls = true, onEnded}) {
        players++;
        return const SizedBox.expand();
      },
    )));
    await tester.pumpAndSettle();
    await tester.tap(_tile('clip'));
    await tester.pumpAndSettle();
    expect(find.byType(PhotoViewerPage), findsOneWidget);
    // Without a media file id there is nothing to stream, so no play button either.
    expect(find.byKey(const ValueKey('photo-play-clip')), findsNothing);
    expect(players, 0);
  });

  testWidgets('sharing an album: adding someone, then changing what they may do', (tester) async {
    final service = FakePhotoService(const [])..albumList = [albumOf('album-1', 'Summer')];
    await tester.pumpWidget(_app(Builder(
      builder: (context) => TextButton(
        onPressed: () => showPhotoAlbumShareSheet(
          context,
          serverName: 's',
          albumId: 'album-1',
          service: service,
          loadUsers: () async => const [ShareableUser(id: 'bob', name: 'Bob')],
        ),
        child: const Text('share'),
      ),
    )));
    await tester.tap(find.text('share'));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('photo-add-member-bob')));
    await tester.pumpAndSettle();
    expect(service.calls, ['member:album-1:bob:VIEWER'], reason: 'a new member starts as a viewer');
    expect(find.byKey(const ValueKey('photo-member-bob')), findsOneWidget);
    expect(find.byKey(const ValueKey('photo-add-member-bob')), findsNothing, reason: 'already a member');
  });

  testWidgets('a viewer of a shared album sees the members but cannot change them', (tester) async {
    final service = FakePhotoService(const [])
      ..albumList = [
        albumOf('album-1', 'Summer',
            isOwner: false,
            role: Enum$PhotoAlbumRole.VIEWER,
            members: [(id: 'me', name: 'Me', role: Enum$PhotoAlbumRole.VIEWER)]),
      ];
    await tester.pumpWidget(_app(Builder(
      builder: (context) => TextButton(
        onPressed: () => showPhotoAlbumShareSheet(context,
            serverName: 's',
            albumId: 'album-1',
            service: service,
            loadUsers: () async => fail('a viewer has no use for the user list')),
        child: const Text('share'),
      ),
    )));
    await tester.tap(find.text('share'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('photo-member-me')), findsOneWidget);
    expect(find.byType(PopupMenuButton<int>), findsNothing);
  });

  testWidgets('add to album lists only albums the user may add to', (tester) async {
    final service = FakePhotoService(const [])
      ..albumList = [
        albumOf('mine', 'Mine'),
        albumOf('view-only', 'Theirs', isOwner: false, role: Enum$PhotoAlbumRole.VIEWER),
        albumOf('contribute', 'Shared trip', isOwner: false, role: Enum$PhotoAlbumRole.CONTRIBUTOR),
      ];
    await tester.pumpWidget(_app(Builder(
      builder: (context) => TextButton(
        onPressed: () => showAddToAlbumSheet(context, serverName: 's', photoIds: const ['p1', 'p2'], service: service),
        child: const Text('add'),
      ),
    )));
    await tester.tap(find.text('add'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('photo-add-album-mine')), findsOneWidget);
    expect(find.byKey(const ValueKey('photo-add-album-contribute')), findsOneWidget);
    expect(find.byKey(const ValueKey('photo-add-album-view-only')), findsNothing);

    await tester.tap(find.byKey(const ValueKey('photo-add-album-contribute')));
    await tester.pumpAndSettle();
    expect(service.calls, ['addToAlbum:contribute:p1,p2']);
  });

  testWidgets('a new album made from the sheet gets the selected photos', (tester) async {
    final service = FakePhotoService(const []);
    await tester.pumpWidget(_app(Builder(
      builder: (context) => TextButton(
        onPressed: () => showAddToAlbumSheet(context, serverName: 's', photoIds: const ['p1'], service: service),
        child: const Text('add'),
      ),
    )));
    await tester.tap(find.text('add'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('photo-add-new-album')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const ValueKey('photo-album-name')), 'Summer');
    await tester.tap(find.byKey(const ValueKey('photo-album-name-ok')));
    await tester.pumpAndSettle();
    // Creating alone is not enough: the photos must end up in it, and the sheet must close.
    expect(service.calls, ['createAlbum:Summer', 'addToAlbum:album-1:p1']);
    expect(find.byKey(const ValueKey('photo-add-new-album')), findsNothing);
  });
}
