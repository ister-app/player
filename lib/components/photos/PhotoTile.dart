import 'package:flutter_blurhash/flutter_blurhash.dart';
import 'package:material_ui/material_ui.dart';
import 'package:player/components/ArtworkImage.dart';
import 'package:player/components/TvFocusable.dart';
import 'package:player/graphql/fragmentPhoto.graphql.dart';
import 'package:player/graphql/schema.graphql.dart';
import 'package:player/utils/photos/PhotoUrls.dart';

import 'PhotoUi.dart';

/// One square in a photo grid: the thumbnail over its blur-hash, with the
/// badges that tell a video, a live photo and a favourite apart, and a check
/// mark while a selection is being made.
class PhotoTile extends StatelessWidget {
  const PhotoTile({
    super.key,
    required this.photo,
    required this.serverName,
    required this.extent,
    this.selected = false,
    this.selecting = false,
    this.onTap,
    this.onLongPress,
  });

  final Fragment$fragmentPhoto photo;
  final String serverName;

  /// The tile's side in logical pixels; decides which thumbnail size is asked for.
  final double extent;
  final bool selected;

  /// A selection is in progress: a tap toggles instead of opening.
  final bool selecting;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final url = PhotoUrls.thumb(photo, serverName);
    Widget picture = ArtworkImage(
      url: url,
      logicalWidth: extent,
      fit: BoxFit.cover,
      placeholder: (_) => _placeholder(theme),
      errorBuilder: (_) => _missing(context, theme),
    );
    if (selected) {
      picture = Padding(padding: const EdgeInsets.all(8), child: picture);
    }
    return TvFocusable(
      key: ValueKey('photo-tile-${photo.id}'),
      borderRadius: BorderRadius.zero,
      onTap: onTap,
      onLongPress: onLongPress,
      // TvFocusable only maps the remote's keys; pointers are handled here. A
      // right click selects, as a long press does on a touch screen.
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        onLongPress: onLongPress,
        onSecondaryTap: onLongPress,
        child: ColoredBox(
        color: selected ? theme.colorScheme.primaryContainer : theme.colorScheme.surfaceContainerHighest,
        child: Stack(
          fit: StackFit.expand,
          children: [
            picture,
            if (photo.kind == Enum$PhotoKind.VIDEO)
              Positioned(
                right: 4,
                bottom: 4,
                child: _Badge(
                  icon: Icons.play_arrow,
                  label: photo.durationMs == null ? null : photoDurationLabel(photo.durationMs!),
                ),
              ),
            if (photo.kind == Enum$PhotoKind.LIVE)
              const Positioned(right: 4, bottom: 4, child: _Badge(icon: Icons.motion_photos_on_outlined)),
            if (photo.favorite)
              const Positioned(left: 4, bottom: 4, child: _Badge(icon: Icons.favorite)),
            if (selecting)
              Positioned(
                left: 4,
                top: 4,
                child: Icon(
                  selected ? Icons.check_circle : Icons.radio_button_unchecked,
                  key: ValueKey('photo-check-${photo.id}'),
                  size: 22,
                  color: selected ? theme.colorScheme.primary : Colors.white,
                  shadows: const [Shadow(blurRadius: 4, color: Colors.black54)],
                ),
              ),
          ],
        ),
        ),
      ),
    );
  }

  Widget _placeholder(ThemeData theme) {
    final hash = photo.blurHash;
    if (hash == null || hash.isEmpty) return const SizedBox.expand();
    return BlurHash(hash: hash, imageFit: BoxFit.cover);
  }

  /// A photo the server has no picture for (still being read, or undecodable).
  Widget _missing(BuildContext context, ThemeData theme) {
    return Center(
      child: Icon(
        photo.kind == Enum$PhotoKind.VIDEO ? Icons.movie_outlined : Icons.image_not_supported_outlined,
        color: theme.colorScheme.onSurfaceVariant,
        semanticLabel: photoLoc(context).photosNoPreview,
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.icon, this.label});

  final IconData icon;
  final String? label;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 14, color: Colors.white),
            if (label != null) ...[
              const SizedBox(width: 2),
              Text(label!, style: const TextStyle(color: Colors.white, fontSize: 11)),
            ],
          ],
        ),
      ),
    );
  }
}

/// The tile of a photo that has not been loaded yet: the grid already knows
/// how many photos a month holds, so the space is there before the photos are.
class PhotoTilePlaceholder extends StatelessWidget {
  const PhotoTilePlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(color: Theme.of(context).colorScheme.surfaceContainerHighest);
  }
}
