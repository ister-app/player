import 'dart:math' as math;

import 'package:flutter/foundation.dart';

/// The geometry of a photo grid: square tiles, a header above every month.
///
/// Pure, so it can be tested without a widget: besides sizing the grid it is
/// what turns "jump to March 2019" into a scroll offset — possible because the
/// height of every month follows from its photo count alone.
@immutable
class PhotoGridLayout {
  const PhotoGridLayout({
    required this.columns,
    required this.tileExtent,
    this.spacing = 2,
    this.headerHeight = 48,
  });

  /// As many columns as fit tiles of about [targetTile] logical pixels, and
  /// never fewer than three: a phone in portrait shows three or four.
  factory PhotoGridLayout.forWidth(double width, {double? targetTile, double spacing = 2}) {
    final target = targetTile ?? (width < 600 ? 110.0 : 170.0);
    final columns = width <= 0 ? 3 : math.max(3, (width / target).floor());
    final extent = width <= 0 ? target : (width - spacing * (columns - 1)) / columns;
    return PhotoGridLayout(columns: columns, tileExtent: extent, spacing: spacing);
  }

  final int columns;
  final double tileExtent;
  final double spacing;
  final double headerHeight;

  int rowsFor(int count) => count <= 0 ? 0 : (count + columns - 1) ~/ columns;

  /// Height of a month's grid, without its header.
  double gridHeight(int count) {
    final rows = rowsFor(count);
    return rows == 0 ? 0 : rows * tileExtent + (rows - 1) * spacing;
  }

  /// Height of a month, header included.
  double sectionHeight(int count) => headerHeight + gridHeight(count);

  /// The scroll offset of the header of the section at [index].
  double offsetOfSection(List<int> counts, int index) {
    var offset = 0.0;
    for (var i = 0; i < index && i < counts.length; i++) {
      offset += sectionHeight(counts[i]);
    }
    return offset;
  }

  /// The section a scroll offset falls in; the last one past the end.
  int sectionAt(List<int> counts, double offset) {
    var top = 0.0;
    for (var i = 0; i < counts.length; i++) {
      top += sectionHeight(counts[i]);
      if (offset < top) return i;
    }
    return math.max(0, counts.length - 1);
  }
}
