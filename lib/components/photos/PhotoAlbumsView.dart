import 'package:material_ui/material_ui.dart';
import 'package:player/components/ArtworkImage.dart';
import 'package:player/components/QueryErrorView.dart';
import 'package:player/components/TvFocusable.dart';
import 'package:player/graphql/fragmentPhotoAlbum.graphql.dart';
import 'package:player/graphql/schema.graphql.dart';
import 'package:player/utils/photos/PhotoService.dart';
import 'package:player/utils/photos/PhotoUrls.dart';

import 'PhotoAlbumSheets.dart';
import 'PhotoBrowser.dart';
import 'PhotoUi.dart';
import 'PhotoUpload.dart';
import 'PhotoViewerPage.dart';

/// The user's albums — their own and the ones shared with them — as cards.
class PhotoAlbumsView extends StatefulWidget {
  const PhotoAlbumsView({super.key, required this.serverName, this.service});

  final String serverName;
  final PhotoService? service;

  @override
  State<PhotoAlbumsView> createState() => _PhotoAlbumsViewState();
}

class _PhotoAlbumsViewState extends State<PhotoAlbumsView> {
  late final PhotoService _service = widget.service ?? PhotoService.instance;
  late Future<List<Fragment$fragmentPhotoAlbum>> _albums;

  @override
  void initState() {
    super.initState();
    _albums = _service.albums(widget.serverName);
    _service.revision.addListener(_reload);
  }

  @override
  void dispose() {
    _service.revision.removeListener(_reload);
    super.dispose();
  }

  void _reload() {
    if (mounted) setState(() => _albums = _service.albums(widget.serverName));
  }

  Future<void> _create() async {
    final loc = photoLoc(context);
    final name = await showPhotoAlbumNameDialog(context, title: loc.photosNewAlbum);
    if (name == null) return;
    try {
      final album = await _service.createAlbum(widget.serverName, name);
      if (mounted) _openAlbum(album);
    } catch (_) {
      if (mounted) showPhotoSnack(context, loc.photosActionFailed);
    }
  }

  void _openAlbum(Fragment$fragmentPhotoAlbum album) {
    pushPhotoPage(context, PhotoAlbumPage(serverName: widget.serverName, album: album, service: _service));
  }

  @override
  Widget build(BuildContext context) {
    final loc = photoLoc(context);
    return FutureBuilder<List<Fragment$fragmentPhotoAlbum>>(
      future: _albums,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return QueryErrorView(exception: snapshot.error, onRetry: _reload);
        }
        final albums = snapshot.data;
        if (albums == null) return const Center(child: CircularProgressIndicator());
        final newAlbum = FilledButton.icon(
          key: const ValueKey('photo-new-album'),
          onPressed: _create,
          icon: const Icon(Icons.add),
          label: Text(loc.photosNewAlbum),
        );
        if (albums.isEmpty) {
          return PhotoEmptyState(
            icon: Icons.photo_album_outlined,
            title: loc.photosNoAlbums,
            hint: loc.photosNoAlbumsHint,
            action: newAlbum,
          );
        }
        return LayoutBuilder(
          builder: (context, constraints) {
            final columns = (constraints.maxWidth / 200).floor().clamp(2, 8);
            final tile = (constraints.maxWidth - 16 * (columns + 1)) / columns;
            return CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                    child: Align(alignment: Alignment.centerLeft, child: newAlbum),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.all(16),
                  sliver: SliverGrid(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: columns,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      mainAxisExtent: tile + 56,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) => PhotoAlbumCard(
                        album: albums[index],
                        serverName: widget.serverName,
                        extent: tile,
                        onTap: () => _openAlbum(albums[index]),
                      ),
                      childCount: albums.length,
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class PhotoAlbumCard extends StatelessWidget {
  const PhotoAlbumCard({
    super.key,
    required this.album,
    required this.serverName,
    required this.extent,
    required this.onTap,
  });

  final Fragment$fragmentPhotoAlbum album;
  final String serverName;
  final double extent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final loc = photoLoc(context);
    final theme = Theme.of(context);
    final cover = album.cover;
    final shared = !album.isOwner || album.members.isNotEmpty;
    return TvFocusable(
      key: ValueKey('photo-album-${album.id}'),
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: SizedBox.square(
              dimension: extent,
              child: ColoredBox(
                color: theme.colorScheme.surfaceContainerHighest,
                child: cover == null
                    ? Icon(Icons.photo_album_outlined, size: 40, color: theme.colorScheme.onSurfaceVariant)
                    : ArtworkImage(
                        url: PhotoUrls.thumb(cover, serverName),
                        logicalWidth: extent,
                        fit: BoxFit.cover,
                        errorBuilder: (_) => Icon(Icons.photo_album_outlined,
                            size: 40, color: theme.colorScheme.onSurfaceVariant),
                      ),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              if (shared)
                Padding(
                  padding: const EdgeInsets.only(right: 4),
                  child: Icon(Icons.group_outlined, size: 16, color: theme.colorScheme.onSurfaceVariant),
                ),
              Expanded(
                child: Text(album.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: theme.textTheme.titleSmall),
              ),
            ],
          ),
          Text(
            album.isOwner
                ? loc.photosPhotoCount(album.photoCount)
                : '${loc.photosPhotoCount(album.photoCount)} · ${loc.photosSharedBy(album.owner.name ?? '')}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
        ],
        ),
      ),
    );
  }
}

/// One album: its photos, and — depending on what the user may do there —
/// adding photos, sharing, renaming, deleting or leaving it.
class PhotoAlbumPage extends StatefulWidget {
  const PhotoAlbumPage({super.key, required this.serverName, required this.album, this.service});

  final String serverName;
  final Fragment$fragmentPhotoAlbum album;
  final PhotoService? service;

  @override
  State<PhotoAlbumPage> createState() => _PhotoAlbumPageState();
}

class _PhotoAlbumPageState extends State<PhotoAlbumPage> {
  late final PhotoService _service = widget.service ?? PhotoService.instance;
  late Fragment$fragmentPhotoAlbum _album = widget.album;
  final GlobalKey<PhotoBrowserState> _browser = GlobalKey();

  Future<void> _refreshAlbum() async {
    try {
      final album = await _service.album(widget.serverName, _album.id);
      if (mounted && album != null) setState(() => _album = album);
    } catch (_) {
      // The header keeps what it showed; the photo list reports its own errors.
    }
  }

  Future<void> _action(String action) async {
    final loc = photoLoc(context);
    switch (action) {
      case 'slideshow':
        _browser.currentState?.startSlideshow();
      case 'rename':
        final name = await showPhotoAlbumNameDialog(context, title: loc.photosRenameAlbum, initial: _album.name);
        if (name == null) return;
        try {
          await _service.renameAlbum(widget.serverName, _album.id, name);
          await _refreshAlbum();
        } catch (_) {
          if (mounted) showPhotoSnack(context, loc.photosActionFailed);
        }
      case 'delete':
        final ok = await confirmPhotoAction(context,
            title: loc.photosDeleteAlbum, body: loc.photosDeleteAlbumConfirm,
            confirmLabel: loc.photosDeleteAlbum, destructive: true);
        if (!ok) return;
        try {
          await _service.deleteAlbum(widget.serverName, _album.id);
          if (mounted) Navigator.of(context).pop();
        } catch (_) {
          if (mounted) showPhotoSnack(context, loc.photosActionFailed);
        }
      case 'leave':
        final ok = await confirmPhotoAction(context,
            title: loc.photosLeaveAlbum, body: loc.photosLeaveAlbumConfirm, confirmLabel: loc.photosLeaveAlbum);
        if (!ok) return;
        try {
          await _service.leaveAlbum(widget.serverName, _album.id);
          if (mounted) Navigator.of(context).pop();
        } catch (_) {
          if (mounted) showPhotoSnack(context, loc.photosActionFailed);
        }
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = photoLoc(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(_album.name, key: const ValueKey('photo-album-title')),
        actions: [
          if (_album.canContribute)
            IconButton(
              key: const ValueKey('photo-album-add'),
              tooltip: loc.photosAddPhotos,
              icon: const Icon(Icons.add_photo_alternate_outlined),
              onPressed: () => pickAndUploadPhotos(context, serverName: widget.serverName, albumId: _album.id),
            ),
          IconButton(
            key: const ValueKey('photo-album-share'),
            tooltip: loc.photosShareAlbum,
            icon: const Icon(Icons.group_add_outlined),
            onPressed: () async {
              await showPhotoAlbumShareSheet(context,
                  serverName: widget.serverName, albumId: _album.id, service: _service);
              await _refreshAlbum();
            },
          ),
          PopupMenuButton<String>(
            key: const ValueKey('photo-album-menu'),
            onSelected: _action,
            itemBuilder: (_) => [
              PopupMenuItem(value: 'slideshow', child: Text(loc.photosSlideshow)),
              if (_album.canManage) PopupMenuItem(value: 'rename', child: Text(loc.photosRenameAlbum)),
              if (_album.isOwner)
                PopupMenuItem(value: 'delete', child: Text(loc.photosDeleteAlbum))
              else
                PopupMenuItem(value: 'leave', child: Text(loc.photosLeaveAlbum)),
            ],
          ),
        ],
      ),
      body: PhotoBrowser(
        key: _browser,
        serverName: widget.serverName,
        filter: Input$PhotoFilterInput(scope: Enum$PhotoScope.ALBUM, albumId: _album.id),
        viewerContext: PhotoViewerContext.album,
        album: _album,
        service: _service,
      ),
    );
  }
}

/// A list of photos with a title and nothing else: a place, the favourites,
/// the photos shared with everybody, the trash.
class PhotoGridPage extends StatelessWidget {
  const PhotoGridPage({
    super.key,
    required this.serverName,
    required this.title,
    required this.filter,
    this.viewerContext = PhotoViewerContext.library,
    this.emptyState,
    this.actions = const [],
    this.service,
  });

  final String serverName;
  final String title;
  final Input$PhotoFilterInput filter;
  final PhotoViewerContext viewerContext;
  final Widget? emptyState;
  final List<Widget> actions;
  final PhotoService? service;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title), actions: actions),
      body: PhotoBrowser(
        serverName: serverName,
        filter: filter,
        viewerContext: viewerContext,
        emptyState: emptyState,
        service: service,
      ),
    );
  }
}
