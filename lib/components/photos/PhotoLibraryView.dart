import 'package:material_ui/material_ui.dart';
import 'package:player/graphql/photoQueries.graphql.dart';
import 'package:player/graphql/schema.graphql.dart';
import 'package:player/utils/photos/PhotoBackupService.dart';
import 'package:player/utils/photos/PhotoService.dart';

import 'PhotoAlbumsView.dart';
import 'PhotoBackupPage.dart';
import 'PhotoBrowser.dart';
import 'PhotoFoldersView.dart';
import 'PhotoPlacesView.dart';
import 'PhotoUi.dart';
import 'PhotoUpload.dart';
import 'PhotoViewerPage.dart';

/// A photo library: the personal timeline, albums, the folders on disk and
/// places, with the rest (favourites, the photos shared with everybody, the
/// trash, adding photos, the phone backup) one menu away.
///
/// Unlike the other library types this is not a list of titles to pick from
/// but a place the user works in, so it brings its own tabs instead of the
/// discover/browse/sort chrome of the library page.
class PhotoLibraryView extends StatefulWidget {
  const PhotoLibraryView({super.key, required this.serverName, this.service});

  final String serverName;
  final PhotoService? service;

  @override
  State<PhotoLibraryView> createState() => _PhotoLibraryViewState();
}

class _PhotoLibraryViewState extends State<PhotoLibraryView> {
  late final PhotoService _service = widget.service ?? PhotoService.instance;
  late Future<Query$photoConfig$photoConfig> _config = _service.config(widget.serverName);
  final GlobalKey<PhotoBrowserState> _timeline = GlobalKey();

  void _menu(String action) {
    final loc = photoLoc(context);
    switch (action) {
      case 'add':
        pickAndUploadPhotos(context, serverName: widget.serverName);
      case 'backup':
        pushPhotoPage(context, PhotoBackupPage(serverName: widget.serverName));
      case 'slideshow':
        _timeline.currentState?.startSlideshow();
      case 'favorites':
        pushPhotoPage(
          context,
          PhotoGridPage(
            serverName: widget.serverName,
            title: loc.photosFavorites,
            filter: Input$PhotoFilterInput(scope: Enum$PhotoScope.ALL, favorite: true),
            service: _service,
          ),
        );
      case 'shared':
        pushPhotoPage(
          context,
          PhotoGridPage(
            serverName: widget.serverName,
            title: loc.photosSharedLibrary,
            filter: Input$PhotoFilterInput(scope: Enum$PhotoScope.SHARED),
            service: _service,
          ),
        );
      case 'trash':
        pushPhotoPage(context, PhotoTrashPage(serverName: widget.serverName, service: _service));
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = photoLoc(context);
    return FutureBuilder<Query$photoConfig$photoConfig>(
      future: _config,
      builder: (context, snapshot) {
        final config = snapshot.data;
        // The tabs do not wait for the config: only the places tab depends on
        // it, and it appears once the server said it has places or a map.
        final hasPlaces = config != null && (config.placesEnabled || config.mapTileUrl != null);
        final tabs = [
          Tab(key: const ValueKey('photo-tab-timeline'), text: loc.photosTabTimeline),
          Tab(key: const ValueKey('photo-tab-albums'), text: loc.photosTabAlbums),
          Tab(key: const ValueKey('photo-tab-folders'), text: loc.photosTabFolders),
          if (hasPlaces) Tab(key: const ValueKey('photo-tab-places'), text: loc.photosTabPlaces),
        ];
        return DefaultTabController(
          key: ValueKey('photo-tabs-${tabs.length}'),
          length: tabs.length,
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(child: TabBar(isScrollable: true, tabAlignment: TabAlignment.start, tabs: tabs)),
                  PopupMenuButton<String>(
                    key: const ValueKey('photo-library-menu'),
                    onSelected: _menu,
                    itemBuilder: (_) => [
                      if (config?.uploadNodeUrl != null)
                        PopupMenuItem(
                            key: const ValueKey('photo-menu-add'), value: 'add', child: Text(loc.photosAddPhotos)),
                      if (config?.uploadNodeUrl != null && PhotoBackupService.supported)
                        PopupMenuItem(
                            key: const ValueKey('photo-menu-backup'), value: 'backup', child: Text(loc.photosBackup)),
                      PopupMenuItem(value: 'slideshow', child: Text(loc.photosSlideshow)),
                      const PopupMenuDivider(),
                      PopupMenuItem(
                          key: const ValueKey('photo-menu-favorites'),
                          value: 'favorites',
                          child: Text(loc.photosFavorites)),
                      PopupMenuItem(value: 'shared', child: Text(loc.photosSharedLibrary)),
                      PopupMenuItem(
                          key: const ValueKey('photo-menu-trash'), value: 'trash', child: Text(loc.photosTrash)),
                    ],
                  ),
                ],
              ),
              Expanded(
                child: TabBarView(
                  // A horizontal swipe belongs to nothing here: the timeline
                  // scrolls vertically, the map pans, the viewer pages.
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    PhotoBrowser(
                      key: _timeline,
                      serverName: widget.serverName,
                      service: _service,
                      emptyState: PhotoEmptyState(
                        icon: Icons.photo_library_outlined,
                        title: loc.photosEmptyTimeline,
                        hint: loc.photosEmptyTimelineHint,
                      ),
                    ),
                    PhotoAlbumsView(serverName: widget.serverName, service: _service),
                    PhotoFoldersView(serverName: widget.serverName, service: _service),
                    if (hasPlaces)
                      PhotoPlacesView(serverName: widget.serverName, config: config, service: _service),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  void didUpdateWidget(PhotoLibraryView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.serverName != widget.serverName) {
      _config = _service.config(widget.serverName);
    }
  }
}

/// The trash: what was deleted and can still be restored, with the choice to
/// delete a selection — or everything — for good.
class PhotoTrashPage extends StatelessWidget {
  const PhotoTrashPage({super.key, required this.serverName, this.service});

  final String serverName;
  final PhotoService? service;

  @override
  Widget build(BuildContext context) {
    final loc = photoLoc(context);
    final photos = service ?? PhotoService.instance;
    return PhotoGridPage(
      serverName: serverName,
      title: loc.photosTrash,
      filter: Input$PhotoFilterInput(scope: Enum$PhotoScope.TRASH),
      viewerContext: PhotoViewerContext.trash,
      service: photos,
      emptyState: PhotoEmptyState(icon: Icons.delete_outline, title: loc.photosTrashIsEmpty),
      actions: [
        Builder(
          builder: (context) => TextButton(
            key: const ValueKey('photo-empty-trash'),
            onPressed: () async {
              final ok = await confirmPhotoAction(context,
                  title: loc.photosEmptyTrash,
                  body: loc.photosEmptyTrashConfirm,
                  confirmLabel: loc.photosEmptyTrash,
                  destructive: true);
              if (!ok) return;
              try {
                await photos.purge(serverName);
              } catch (_) {
                if (context.mounted) showPhotoSnack(context, loc.photosActionFailed);
              }
            },
            child: Text(loc.photosEmptyTrash),
          ),
        ),
      ],
    );
  }
}
