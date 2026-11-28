import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:player/components/QueryErrorView.dart';
import 'package:player/graphql/fragmentPhoto.graphql.dart';
import 'package:player/graphql/fragmentPhotoAlbum.graphql.dart';
import 'package:player/graphql/schema.graphql.dart';
import 'package:player/utils/photos/PhotoOfflineStore.dart';
import 'package:player/utils/photos/PhotoService.dart';
import 'package:player/utils/photos/PhotoTimelineController.dart';

import 'PhotoActions.dart';
import 'PhotoTimelineView.dart';
import 'PhotoUi.dart';
import 'PhotoViewerPage.dart';

/// A timeline of one filter with everything a user does in it: scroll, jump
/// to a date, open a photo, and select several to favourite, add to an album,
/// keep offline or delete. The same widget shows the library, a folder, an
/// album, a place, the favourites and the trash — only the filter and the
/// offered actions ([viewerContext]) differ.
class PhotoBrowser extends StatefulWidget {
  const PhotoBrowser({
    super.key,
    required this.serverName,
    this.filter,
    this.viewerContext = PhotoViewerContext.library,
    this.album,
    this.emptyState,
    this.service,
    this.videoBuilder,
  });

  final String serverName;
  final Input$PhotoFilterInput? filter;
  final PhotoViewerContext viewerContext;

  /// The album being shown, for [PhotoViewerContext.album].
  final Fragment$fragmentPhotoAlbum? album;
  final Widget? emptyState;
  final PhotoService? service;
  final PhotoVideoBuilder? videoBuilder;

  @override
  State<PhotoBrowser> createState() => PhotoBrowserState();
}

class PhotoBrowserState extends State<PhotoBrowser> {
  late final PhotoService _service = widget.service ?? PhotoService.instance;
  late final PhotoActions _actions = PhotoActions(serverName: widget.serverName, service: _service);
  late PhotoTimelineController _controller;
  final GlobalKey<PhotoTimelineViewState> _timeline = GlobalKey();

  /// The service revision this list reflects; a newer one means something
  /// changed elsewhere (an upload finished, another page trashed a photo).
  int _revision = 0;

  PhotoTimelineController get controller => _controller;

  @override
  void initState() {
    super.initState();
    _controller = _newController();
    _revision = _service.revision.value;
    _service.revision.addListener(_onServiceChanged);
  }

  PhotoTimelineController _newController() =>
      PhotoTimelineController(serverName: widget.serverName, filter: widget.filter, service: _service)..load();

  @override
  void didUpdateWidget(PhotoBrowser oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.serverName != widget.serverName || !_sameFilter(oldWidget.filter, widget.filter)) {
      _controller.dispose();
      _controller = _newController();
    }
  }

  static bool _sameFilter(Input$PhotoFilterInput? a, Input$PhotoFilterInput? b) =>
      mapEquals(a?.toJson(), b?.toJson());

  @override
  void dispose() {
    _service.revision.removeListener(_onServiceChanged);
    _controller.dispose();
    super.dispose();
  }

  void _onServiceChanged() {
    if (_service.revision.value == _revision) return;
    _revision = _service.revision.value;
    _controller.refresh();
  }

  /// A change this list made itself is already applied to it; reloading for
  /// it would only make the grid blink.
  void _absorbOwnChange() => _revision = _service.revision.value;

  Future<void> refresh() => _controller.refresh();

  void _open(Fragment$fragmentPhoto photo, {bool slideshow = false}) {
    pushPhotoPage(
      context,
      PhotoViewerPage(
        serverName: widget.serverName,
        sequence: _controller,
        initialId: photo.id,
        viewerContext: widget.viewerContext,
        album: widget.album,
        service: _service,
        videoBuilder: widget.videoBuilder,
        startSlideshow: slideshow,
      ),
      fullscreen: true,
    ).then((_) => _absorbOwnChange());
  }

  /// Starts a slideshow at the first loaded photo.
  void startSlideshow() {
    final photos = _controller.photos;
    if (photos.isNotEmpty) _open(photos.first, slideshow: true);
  }

  Future<void> jumpToDate() async {
    final month = await showPhotoMonthPicker(context, _controller.buckets);
    if (month != null) _timeline.currentState?.jumpToMonth(month);
  }

  // ---- selection actions -----------------------------------------------------------

  List<String> get _selectedIds => _controller.selection.toList();

  Future<void> _favorite() async {
    final ids = _selectedIds;
    // Mark when any of them is not one yet; clear only when all already are.
    final favorite = !_controller.selectedPhotos.every((p) => p.favorite);
    if (await _actions.setFavorite(context, ids, favorite)) {
      _controller.setFavorite(ids.toSet(), favorite);
      _controller.clearSelection();
    }
  }

  Future<void> _addToAlbum() async {
    await _actions.addToAlbum(context, _selectedIds);
    _absorbOwnChange();
    _controller.clearSelection();
  }

  Future<void> _trash() async {
    final trashed = await _actions.trash(context, _selectedIds);
    _absorbOwnChange();
    _controller.removePhotos(trashed);
  }

  Future<void> _restore() async {
    final restored = await _actions.restore(context, _selectedIds);
    _absorbOwnChange();
    _controller.removePhotos(restored);
  }

  Future<void> _deleteForever() async {
    final ids = _selectedIds;
    if (await _actions.deleteForever(context, ids)) {
      _absorbOwnChange();
      _controller.removePhotos(ids.toSet());
    }
  }

  Future<void> _removeFromAlbum() async {
    final album = widget.album;
    final ids = _selectedIds;
    if (album != null && await _actions.removeFromAlbum(context, album.id, ids)) {
      _absorbOwnChange();
      _controller.removePhotos(ids.toSet());
    }
  }

  Future<void> _keepOffline() async {
    final photos = _controller.selectedPhotos;
    final saved = await PhotoOfflineStore.instance.save(widget.serverName, photos);
    if (!mounted) return;
    _controller.clearSelection();
    showPhotoSnack(context, photoLoc(context).photosOfflineSaved(saved));
  }

  // ---- build -----------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _controller,
      builder: (context, _) {
        if (_controller.error != null && !_controller.loaded) {
          return QueryErrorView(exception: _controller.error, onRetry: _controller.refresh);
        }
        if (_controller.loading) {
          return const Center(child: CircularProgressIndicator());
        }
        return Stack(
          children: [
            RefreshIndicator(
              onRefresh: _controller.refresh,
              child: PhotoTimelineView(
                key: _timeline,
                controller: _controller,
                serverName: widget.serverName,
                onOpen: _open,
                bottomPadding: 88,
                emptyState: _scrollableEmpty(context),
              ),
            ),
            if (!_controller.selecting && _controller.buckets.length > 3)
              Positioned(
                right: 16,
                bottom: 16,
                child: FloatingActionButton.small(
                  key: const ValueKey('photo-jump'),
                  heroTag: null,
                  tooltip: photoLoc(context).photosJumpToDate,
                  onPressed: jumpToDate,
                  child: const Icon(Icons.calendar_month_outlined),
                ),
              ),
            if (_controller.selecting)
              Positioned(left: 12, right: 12, bottom: 12, child: SafeArea(child: _selectionBar(context))),
          ],
        );
      },
    );
  }

  /// The empty state inside a scroll view, so pull-to-refresh still works.
  Widget _scrollableEmpty(BuildContext context) {
    final empty = widget.emptyState ??
        PhotoEmptyState(icon: Icons.photo_library_outlined, title: photoLoc(context).photosEmptyList);
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: SizedBox(height: constraints.maxHeight, child: empty),
      ),
    );
  }

  Widget _selectionBar(BuildContext context) {
    final loc = photoLoc(context);
    final theme = Theme.of(context);
    final album = widget.album;
    final trash = widget.viewerContext == PhotoViewerContext.trash;
    Widget action(String key, IconData icon, String tooltip, VoidCallback onPressed) => IconButton(
          key: ValueKey('photo-action-$key'),
          icon: Icon(icon),
          tooltip: tooltip,
          onPressed: onPressed,
        );
    return Material(
      key: const ValueKey('photo-selection-bar'),
      elevation: 6,
      borderRadius: BorderRadius.circular(28),
      color: theme.colorScheme.surfaceContainerHigh,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
        child: Row(
          children: [
            IconButton(
              key: const ValueKey('photo-selection-clear'),
              icon: const Icon(Icons.close),
              tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
              onPressed: _controller.clearSelection,
            ),
            Expanded(
              child: Text(
                loc.photosSelectedCount(_controller.selection.length),
                style: theme.textTheme.titleSmall,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (trash) ...[
              action('restore', Icons.restore_from_trash_outlined, loc.photosRestore, _restore),
              action('delete-forever', Icons.delete_forever_outlined, loc.photosDeleteForever, _deleteForever),
            ] else ...[
              action('favorite', Icons.favorite_border, loc.photosFavorite, _favorite),
              action('album', Icons.photo_album_outlined, loc.photosAddToAlbum, _addToAlbum),
              if (!kIsWeb) action('offline', Icons.offline_pin_outlined, loc.photosOfflineSave, _keepOffline),
              if (widget.viewerContext == PhotoViewerContext.album && album != null && album.canContribute)
                action('remove-from-album', Icons.remove_circle_outline, loc.photosRemoveFromAlbum, _removeFromAlbum),
              action('trash', Icons.delete_outline, loc.photosMoveToTrash, _trash),
            ],
          ],
        ),
      ),
    );
  }
}
