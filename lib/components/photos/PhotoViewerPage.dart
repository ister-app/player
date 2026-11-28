import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_blurhash/flutter_blurhash.dart';
import 'package:material_ui/material_ui.dart';
import 'package:player/components/ArtworkImage.dart';
import 'package:player/graphql/fragmentPhoto.graphql.dart';
import 'package:player/graphql/fragmentPhotoAlbum.graphql.dart';
import 'package:player/graphql/schema.graphql.dart';
import 'package:player/utils/ScreenWakelock.dart';
import 'package:player/utils/photos/PhotoOfflineStore.dart';
import 'package:player/utils/photos/PhotoService.dart';
import 'package:player/utils/photos/PhotoTimelineController.dart';
import 'package:player/utils/photos/PhotoUrls.dart';
import 'package:url_launcher/url_launcher.dart';

import 'PhotoActions.dart';
import 'PhotoInfoSheet.dart';
import 'PhotoUi.dart';
import 'PhotoVideoPlayer.dart';

/// Where the viewer was opened from, which decides the actions it offers.
enum PhotoViewerContext {
  /// A timeline, folder, place or favourites list.
  library,

  /// An album: adds "remove from album" and "use as cover".
  album,

  /// The trash: restore and delete permanently instead of everything else.
  trash,
}

/// Starts the video of a page; tests replace it so no media_kit player is made.
typedef PhotoVideoBuilder = Widget Function(String url, {bool loop, bool showControls, VoidCallback? onEnded});

/// One photo at a time, full screen: swipe (or arrow keys, or a D-pad) to the
/// next, pinch or double-tap to zoom, tap to hide the bars.
///
/// The picture is painted in up to three steps so something is on screen at
/// once: the blur-hash, the thumbnail the grid already has in its cache, then
/// the server's preview. Zooming in fetches the full-resolution image.
class PhotoViewerPage extends StatefulWidget {
  const PhotoViewerPage({
    super.key,
    required this.serverName,
    required this.sequence,
    required this.initialId,
    this.viewerContext = PhotoViewerContext.library,
    this.album,
    this.service,
    this.videoBuilder,
    this.startSlideshow = false,
  });

  final String serverName;
  final PhotoSequence sequence;
  final String initialId;
  final PhotoViewerContext viewerContext;

  /// The album the photos are shown in, for [PhotoViewerContext.album].
  final Fragment$fragmentPhotoAlbum? album;
  final PhotoService? service;
  final PhotoVideoBuilder? videoBuilder;
  final bool startSlideshow;

  /// Seconds a photo stays up in a slideshow.
  static const slideshowInterval = Duration(seconds: 5);

  @override
  State<PhotoViewerPage> createState() => _PhotoViewerPageState();
}

class _PhotoViewerPageState extends State<PhotoViewerPage> {
  late final PhotoActions _actions = PhotoActions(serverName: widget.serverName, service: widget.service);
  late PageController _pages;
  late List<Fragment$fragmentPhoto> _photos;
  late int _index;
  bool _chrome = true;
  bool _zoomed = false;
  Timer? _slideshow;
  ScreenWakelockToken? _wakelock;
  final FocusNode _focus = FocusNode(debugLabel: 'photo-viewer');

  Fragment$fragmentPhoto? get _current => _index >= 0 && _index < _photos.length ? _photos[_index] : null;

  @override
  void initState() {
    super.initState();
    _photos = widget.sequence.photos;
    final at = _photos.indexWhere((p) => p.id == widget.initialId);
    _index = at < 0 ? 0 : at;
    _pages = PageController(initialPage: _index);
    widget.sequence.addListener(_sequenceChanged);
    widget.sequence.ensureAround(_index);
    if (widget.startSlideshow) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _toggleSlideshow());
    }
  }

  @override
  void dispose() {
    widget.sequence.removeListener(_sequenceChanged);
    _slideshow?.cancel();
    _wakelock?.release();
    _pages.dispose();
    _focus.dispose();
    super.dispose();
  }

  /// The list grew (the next month arrived) or shrank (a photo was trashed):
  /// stay on the photo that is showing, or on its successor when it is gone.
  void _sequenceChanged() {
    if (!mounted) return;
    final id = _current?.id;
    final photos = widget.sequence.photos;
    if (photos.isEmpty) {
      Navigator.of(context).maybePop();
      return;
    }
    var index = id == null ? -1 : photos.indexWhere((p) => p.id == id);
    if (index < 0) index = _index.clamp(0, photos.length - 1);
    setState(() {
      _photos = photos;
      _index = index;
    });
    if (_pages.hasClients && _pages.page?.round() != index) {
      _pages.jumpToPage(index);
    }
  }

  void _onPage(int index) {
    setState(() {
      _index = index;
      _zoomed = false;
    });
    widget.sequence.ensureAround(index);
  }

  void _go(int delta) {
    final target = _index + delta;
    if (target < 0 || target >= _photos.length || !_pages.hasClients) return;
    _pages.animateToPage(target, duration: const Duration(milliseconds: 220), curve: Curves.easeOut);
  }

  void _toggleSlideshow() {
    if (_slideshow != null) {
      _slideshow?.cancel();
      _slideshow = null;
      _wakelock?.release();
      _wakelock = null;
      setState(() => _chrome = true);
      return;
    }
    _wakelock = ScreenWakelock.acquire();
    setState(() => _chrome = false);
    _slideshow = Timer.periodic(PhotoViewerPage.slideshowInterval, (_) {
      if (!mounted) return;
      // A video plays out by itself; the slideshow waits on it rather than cut it off.
      if (_current?.kind == Enum$PhotoKind.VIDEO) return;
      if (_index + 1 >= _photos.length) {
        _toggleSlideshow();
      } else {
        _go(1);
      }
    });
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    final key = event.logicalKey;
    if (key == LogicalKeyboardKey.arrowRight || key == LogicalKeyboardKey.pageDown) {
      _go(1);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowLeft || key == LogicalKeyboardKey.pageUp) {
      _go(-1);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.escape) {
      Navigator.of(context).maybePop();
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.select || key == LogicalKeyboardKey.enter || key == LogicalKeyboardKey.space) {
      setState(() => _chrome = !_chrome);
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  // ---- actions -----------------------------------------------------------------

  Future<void> _toggleFavorite(Fragment$fragmentPhoto photo) async {
    final favorite = !photo.favorite;
    _applyFavorite(photo.id, favorite);
    if (!await _actions.setFavorite(context, [photo.id], favorite)) {
      _applyFavorite(photo.id, !favorite);
    }
  }

  void _applyFavorite(String id, bool favorite) {
    final sequence = widget.sequence;
    if (sequence is PhotoTimelineController) {
      sequence.setFavorite({id}, favorite);
    } else {
      setState(() {
        _photos = [for (final p in _photos) p.id == id ? p.copyWith(favorite: favorite) : p];
      });
    }
  }

  void _removeLocally(Set<String> ids) {
    final sequence = widget.sequence;
    if (sequence is PhotoTimelineController) {
      sequence.removePhotos(ids);
    } else if (sequence is StaticPhotoSequence) {
      sequence.remove(ids);
    }
  }

  Future<void> _trash(Fragment$fragmentPhoto photo) async {
    final trashed = await _actions.trash(context, [photo.id]);
    _removeLocally(trashed);
  }

  Future<void> _menu(String action, Fragment$fragmentPhoto photo) async {
    final loc = photoLoc(context);
    switch (action) {
      case 'slideshow':
        _toggleSlideshow();
      case 'album':
        await _actions.addToAlbum(context, [photo.id]);
      case 'original':
        await launchUrl(Uri.parse(PhotoUrls.original(photo, widget.serverName)),
            mode: LaunchMode.externalApplication);
      case 'offline':
        final saved = await PhotoOfflineStore.instance.save(widget.serverName, [photo]);
        if (mounted) showPhotoSnack(context, loc.photosOfflineSaved(saved));
      case 'cover':
        final album = widget.album;
        if (album != null) await _actions.setAlbumCover(context, album.id, photo);
      case 'removeFromAlbum':
        final album = widget.album;
        if (album != null && await _actions.removeFromAlbum(context, album.id, [photo.id])) {
          _removeLocally({photo.id});
        }
      case 'trash':
        await _trash(photo);
      case 'restore':
        _removeLocally(await _actions.restore(context, [photo.id]));
      case 'deleteForever':
        if (await _actions.deleteForever(context, [photo.id])) _removeLocally({photo.id});
    }
  }

  List<PopupMenuEntry<String>> _menuItems(BuildContext context, Fragment$fragmentPhoto photo) {
    final loc = photoLoc(context);
    PopupMenuItem<String> item(String value, IconData icon, String label) => PopupMenuItem<String>(
          value: value,
          child: Row(children: [Icon(icon, size: 20), const SizedBox(width: 12), Flexible(child: Text(label))]),
        );
    if (widget.viewerContext == PhotoViewerContext.trash) {
      return [
        item('restore', Icons.restore_from_trash_outlined, loc.photosRestore),
        item('deleteForever', Icons.delete_forever_outlined, loc.photosDeleteForever),
      ];
    }
    final album = widget.album;
    return [
      item('slideshow', Icons.slideshow_outlined, loc.photosSlideshow),
      item('album', Icons.photo_album_outlined, loc.photosAddToAlbum),
      item('original', Icons.download_outlined, loc.photosDownloadOriginal),
      if (!kIsWeb) item('offline', Icons.offline_pin_outlined, loc.photosOfflineSave),
      if (widget.viewerContext == PhotoViewerContext.album && album != null) ...[
        if (album.canManage) item('cover', Icons.image_outlined, loc.photosSetAsCover),
        if (album.canContribute) item('removeFromAlbum', Icons.remove_circle_outline, loc.photosRemoveFromAlbum),
      ],
      const PopupMenuDivider(),
      item('trash', Icons.delete_outline, loc.photosMoveToTrash),
    ];
  }

  // ---- build -------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final loc = photoLoc(context);
    final photo = _current;
    return Focus(
      focusNode: _focus,
      autofocus: true,
      onKeyEvent: _onKey,
      child: Scaffold(
        backgroundColor: Colors.black,
        extendBodyBehindAppBar: true,
        appBar: !_chrome || photo == null
            ? null
            : AppBar(
                backgroundColor: Colors.black45,
                foregroundColor: Colors.white,
                elevation: 0,
                title: Text(photoDateLabel(context, photo.takenAt),
                    key: const ValueKey('photo-viewer-date'), style: const TextStyle(fontSize: 16)),
                actions: [
                  if (widget.viewerContext != PhotoViewerContext.trash)
                    IconButton(
                      key: const ValueKey('photo-viewer-favorite'),
                      tooltip: photo.favorite ? loc.photosUnfavorite : loc.photosFavorite,
                      icon: Icon(photo.favorite ? Icons.favorite : Icons.favorite_border),
                      onPressed: () => _toggleFavorite(photo),
                    ),
                  IconButton(
                    key: const ValueKey('photo-viewer-info'),
                    tooltip: loc.photosInfo,
                    icon: const Icon(Icons.info_outline),
                    onPressed: () => showPhotoInfoSheet(context,
                        serverName: widget.serverName, photo: photo, service: widget.service),
                  ),
                  PopupMenuButton<String>(
                    key: const ValueKey('photo-viewer-menu'),
                    onSelected: (action) => _menu(action, photo),
                    itemBuilder: (context) => _menuItems(context, photo),
                  ),
                ],
              ),
        body: _photos.isEmpty
            ? const SizedBox.shrink()
            : PageView.builder(
                key: const ValueKey('photo-viewer-pages'),
                controller: _pages,
                // While zoomed in, a horizontal drag pans the picture.
                physics: _zoomed ? const NeverScrollableScrollPhysics() : null,
                itemCount: _photos.length,
                onPageChanged: _onPage,
                itemBuilder: (context, index) {
                  final item = _photos[index];
                  return _PhotoPage(
                    key: ValueKey('photo-page-${item.id}'),
                    photo: item,
                    serverName: widget.serverName,
                    active: index == _index,
                    videoBuilder: widget.videoBuilder,
                    onTap: () => setState(() => _chrome = !_chrome),
                    onZoomChanged: (zoomed) {
                      if (zoomed != _zoomed && index == _index) setState(() => _zoomed = zoomed);
                    },
                    onVideoEnded: () {
                      if (_slideshow != null) _go(1);
                    },
                  );
                },
              ),
      ),
    );
  }
}

class _PhotoPage extends StatefulWidget {
  const _PhotoPage({
    super.key,
    required this.photo,
    required this.serverName,
    required this.active,
    required this.onTap,
    required this.onZoomChanged,
    required this.onVideoEnded,
    this.videoBuilder,
  });

  final Fragment$fragmentPhoto photo;
  final String serverName;

  /// This is the page on screen (not a neighbour kept alive beside it).
  final bool active;
  final VoidCallback onTap;
  final ValueChanged<bool> onZoomChanged;
  final VoidCallback onVideoEnded;
  final PhotoVideoBuilder? videoBuilder;

  @override
  State<_PhotoPage> createState() => _PhotoPageState();
}

class _PhotoPageState extends State<_PhotoPage> {
  final TransformationController _transform = TransformationController();
  bool _zoomed = false;
  bool _playing = false;
  TapDownDetails? _doubleTapAt;

  @override
  void initState() {
    super.initState();
    _transform.addListener(_transformed);
  }

  @override
  void didUpdateWidget(_PhotoPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Swiped away: stop the clip and undo the zoom, so coming back starts clean.
    if (oldWidget.active && !widget.active) {
      _transform.value = Matrix4.identity();
      if (_playing) setState(() => _playing = false);
    }
  }

  @override
  void dispose() {
    _transform.dispose();
    super.dispose();
  }

  void _transformed() {
    final zoomed = _transform.value.getMaxScaleOnAxis() > 1.01;
    if (zoomed != _zoomed) {
      setState(() => _zoomed = zoomed);
      widget.onZoomChanged(zoomed);
    }
  }

  void _doubleTap() {
    if (_zoomed) {
      _transform.value = Matrix4.identity();
      return;
    }
    final at = _doubleTapAt?.localPosition;
    if (at == null) return;
    const scale = 2.5;
    // Zoom around the tapped point: it stays under the finger.
    _transform.value = Matrix4.identity()
      ..translateByDouble(-at.dx * (scale - 1), -at.dy * (scale - 1), 0, 1)
      ..scaleByDouble(scale, scale, 1, 1);
  }

  Widget _video(String url, {bool loop = false, bool showControls = true, VoidCallback? onEnded}) {
    final builder = widget.videoBuilder;
    if (builder != null) return builder(url, loop: loop, showControls: showControls, onEnded: onEnded);
    return PhotoVideoPlayer(url: url, loop: loop, showControls: showControls, onEnded: onEnded);
  }

  @override
  Widget build(BuildContext context) {
    final photo = widget.photo;
    final loc = photoLoc(context);
    final isVideo = photo.kind == Enum$PhotoKind.VIDEO;
    final videoUrl = PhotoUrls.video(photo, widget.serverName);

    if (isVideo && _playing && videoUrl != null) {
      return _video(videoUrl, onEnded: widget.onVideoEnded);
    }

    final picture = LayoutBuilder(
      builder: (context, constraints) => _picture(context, constraints.biggest),
    );
    return Stack(
      fit: StackFit.expand,
      children: [
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.onTap,
          onDoubleTapDown: isVideo ? null : (details) => _doubleTapAt = details,
          onDoubleTap: isVideo ? null : _doubleTap,
          child: isVideo
              ? picture
              : InteractiveViewer(
                  transformationController: _transform,
                  maxScale: 8,
                  // At rest a horizontal drag belongs to the page view.
                  panEnabled: _zoomed,
                  child: picture,
                ),
        ),
        if (isVideo && videoUrl != null)
          Center(
            child: IconButton.filled(
              key: ValueKey('photo-play-${photo.id}'),
              iconSize: 48,
              style: IconButton.styleFrom(backgroundColor: Colors.black54, foregroundColor: Colors.white),
              icon: const Icon(Icons.play_arrow),
              onPressed: () => setState(() => _playing = true),
            ),
          ),
        if (photo.kind == Enum$PhotoKind.LIVE) ...[
          if (_playing)
            IgnorePointer(
              child: _video(PhotoUrls.motion(photo, widget.serverName),
                  showControls: false, onEnded: () {
                if (mounted) setState(() => _playing = false);
              }),
            ),
          Positioned(
            left: 12,
            bottom: 24,
            child: SafeArea(
              child: ActionChip(
                key: ValueKey('photo-live-${photo.id}'),
                avatar: Icon(_playing ? Icons.stop : Icons.motion_photos_on_outlined, size: 18),
                label: Text(loc.photosLive),
                onPressed: () => setState(() => _playing = !_playing),
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _picture(BuildContext context, Size size) {
    final photo = widget.photo;
    final thumb = PhotoUrls.thumb(photo, widget.serverName);
    if (thumb == null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.image_not_supported_outlined, color: Colors.white54, size: 56),
            const SizedBox(height: 8),
            Text(photoLoc(context).photosNoPreview, style: const TextStyle(color: Colors.white70)),
          ],
        ),
      );
    }
    final hash = photo.blurHash;
    // Only a still gets the full-resolution layer, and only once zoomed in:
    // the preview is as sharp as the screen at rest.
    final ImageProvider? full = _zoomed && photo.kind != Enum$PhotoKind.VIDEO
        ? ArtworkImage.providerFor(PhotoUrls.full(photo, widget.serverName), physicalWidth: 4096)
        : null;
    return Stack(
      fit: StackFit.expand,
      children: [
        if (hash != null && hash.isNotEmpty)
          Center(
            child: AspectRatio(
              aspectRatio: _aspect(photo),
              child: BlurHash(hash: hash, imageFit: BoxFit.cover),
            ),
          ),
        // The grid's thumbnail: in the cache already, so it paints at once.
        ArtworkImage(url: thumb, logicalWidth: 110, fit: BoxFit.contain),
        ArtworkImage(url: thumb, logicalWidth: size.width, fit: BoxFit.contain),
        if (full != null)
          Image(
            image: full,
            fit: BoxFit.contain,
            gaplessPlayback: true,
            frameBuilder: (context, child, frame, _) =>
                AnimatedOpacity(opacity: frame == null ? 0 : 1, duration: const Duration(milliseconds: 120), child: child),
            errorBuilder: (_, _, _) => const SizedBox.shrink(),
          ),
      ],
    );
  }

  static double _aspect(Fragment$fragmentPhoto photo) {
    final w = photo.width, h = photo.height;
    return w == null || h == null || w <= 0 || h <= 0 ? 4 / 3 : w / h;
  }
}
