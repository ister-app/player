import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:player/graphql/fragmentPhoto.graphql.dart';
import 'package:player/utils/photos/PhotoGridLayout.dart';
import 'package:player/utils/photos/PhotoTimelineController.dart';

import 'PhotoTile.dart';
import 'PhotoUi.dart';

/// The scrolling grid of a timeline: one section per month, newest first.
///
/// Every month is a sliver grid whose child count is the bucket's photo count,
/// so the scroll extent is exact from the first frame and the scrollbar can be
/// dragged anywhere in a library of any size. The photos of a month are asked
/// for when one of its tiles is first built; until they arrive the tiles are
/// placeholders of the right size.
class PhotoTimelineView extends StatefulWidget {
  const PhotoTimelineView({
    super.key,
    required this.controller,
    required this.serverName,
    required this.onOpen,
    this.emptyState,
    this.bottomPadding = 0,
  });

  final PhotoTimelineController controller;
  final String serverName;

  /// A tap on a photo while nothing is selected.
  final ValueChanged<Fragment$fragmentPhoto> onOpen;
  final Widget? emptyState;

  /// Room kept free under the last row (a selection bar floats there).
  final double bottomPadding;

  @override
  State<PhotoTimelineView> createState() => PhotoTimelineViewState();
}

class PhotoTimelineViewState extends State<PhotoTimelineView> {
  final ScrollController _scroll = ScrollController();
  final Set<String> _wanted = {};
  Timer? _fetchTimer;
  PhotoGridLayout _layout = const PhotoGridLayout(columns: 3, tileExtent: 110);

  @override
  void dispose() {
    _fetchTimer?.cancel();
    _scroll.dispose();
    super.dispose();
  }

  /// Scrolls the header of [month] to the top. Works for a month that was
  /// never loaded: its position follows from the counts before it.
  void jumpToMonth(String month) {
    final buckets = widget.controller.buckets;
    final index = buckets.indexWhere((b) => b.month == month);
    if (index < 0 || !_scroll.hasClients) return;
    final offset = _layout.offsetOfSection([for (final b in buckets) b.count], index);
    _scroll.jumpTo(offset.clamp(0.0, _scroll.position.maxScrollExtent));
  }

  /// Months are requested a beat after their tiles are built, and only the
  /// last few: a drag of the scrollbar across ten years builds tiles of every
  /// month on the way and should fetch only where it stops.
  void _want(String month) {
    _wanted
      ..remove(month)
      ..add(month);
    _fetchTimer ??= Timer(const Duration(milliseconds: 80), () {
      _fetchTimer = null;
      final months = _wanted.toList();
      _wanted.clear();
      for (final wanted in months.length > 3 ? months.sublist(months.length - 3) : months) {
        widget.controller.ensureMonth(wanted);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        if (controller.isEmpty && widget.emptyState != null) {
          return widget.emptyState!;
        }
        return LayoutBuilder(
          builder: (context, constraints) {
            _layout = PhotoGridLayout.forWidth(constraints.maxWidth);
            return Scrollbar(
              controller: _scroll,
              interactive: true,
              child: CustomScrollView(
                key: const ValueKey('photo-timeline'),
                controller: _scroll,
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  for (final bucket in controller.buckets) ..._section(context, bucket),
                  SliverToBoxAdapter(child: SizedBox(height: widget.bottomPadding)),
                ],
              ),
            );
          },
        );
      },
    );
  }

  List<Widget> _section(BuildContext context, PhotoBucket bucket) {
    final controller = widget.controller;
    final theme = Theme.of(context);
    final loaded = controller.photosOf(bucket.month);
    final allSelected = loaded != null && loaded.isNotEmpty && loaded.every((p) => controller.isSelected(p.id));
    return [
      SliverToBoxAdapter(
        child: SizedBox(
          height: _layout.headerHeight,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 8, 4),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    photoMonthLabel(context, bucket.month),
                    key: ValueKey('photo-month-${bucket.month}'),
                    style: theme.textTheme.titleMedium,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (controller.monthFailed(bucket.month))
                  IconButton(
                    icon: const Icon(Icons.refresh),
                    tooltip: MaterialLocalizations.of(context).refreshIndicatorSemanticLabel,
                    onPressed: () => controller.ensureMonth(bucket.month),
                  )
                else if (controller.selecting && loaded != null)
                  IconButton(
                    icon: Icon(allSelected ? Icons.check_circle : Icons.radio_button_unchecked),
                    onPressed: () => controller.selectMonth(bucket.month),
                  ),
              ],
            ),
          ),
        ),
      ),
      SliverGrid(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: _layout.columns,
          mainAxisSpacing: _layout.spacing,
          crossAxisSpacing: _layout.spacing,
        ),
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            final photos = controller.photosOf(bucket.month);
            if (photos == null) {
              if (!controller.monthFailed(bucket.month)) _want(bucket.month);
              return const PhotoTilePlaceholder();
            }
            if (index >= photos.length) return const PhotoTilePlaceholder();
            final photo = photos[index];
            return PhotoTile(
              photo: photo,
              serverName: widget.serverName,
              extent: _layout.tileExtent,
              selected: controller.isSelected(photo.id),
              selecting: controller.selecting,
              onTap: () => controller.selecting
                  ? controller.toggleSelection(photo.id)
                  : widget.onOpen(photo),
              onLongPress: () => controller.toggleSelection(photo.id),
            );
          },
          childCount: bucket.count,
          addAutomaticKeepAlives: false,
        ),
      ),
    ];
  }
}

/// A bottom sheet listing the months of a timeline per year; pops with the
/// chosen `yyyy-MM`.
Future<String?> showPhotoMonthPicker(BuildContext context, List<PhotoBucket> buckets) {
  final years = <int, List<PhotoBucket>>{};
  for (final bucket in buckets) {
    years.putIfAbsent(bucket.year, () => []).add(bucket);
  }
  return showModalBottomSheet<String>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (sheetContext) => DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.6,
      maxChildSize: 0.9,
      builder: (_, scrollController) => ListView(
        controller: scrollController,
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          for (final entry in years.entries) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
              child: Text('${entry.key}', style: Theme.of(sheetContext).textTheme.titleMedium),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Wrap(
                spacing: 8,
                runSpacing: 4,
                children: [
                  for (final bucket in entry.value)
                    ActionChip(
                      key: ValueKey('photo-jump-${bucket.month}'),
                      label: Text(photoMonthLabel(sheetContext, bucket.month).split(' ').first),
                      onPressed: () => Navigator.of(sheetContext).pop(bucket.month),
                    ),
                ],
              ),
            ),
          ],
        ],
      ),
    ),
  );
}
