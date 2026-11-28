import 'package:flutter_test/flutter_test.dart';
import 'package:player/components/photos/PhotoPlacesView.dart';
import 'package:player/utils/photos/PhotoGridLayout.dart';

void main() {
  group('PhotoGridLayout', () {
    test('a phone shows at least three columns, and the tiles fill the width exactly', () {
      final layout = PhotoGridLayout.forWidth(360);
      expect(layout.columns, 3);
      expect(layout.columns * layout.tileExtent + (layout.columns - 1) * layout.spacing, closeTo(360, 0.001));
    });

    test('a wide window gets more columns of about the target size', () {
      final layout = PhotoGridLayout.forWidth(1700);
      expect(layout.columns, 10);
      expect(layout.tileExtent, greaterThan(150));
    });

    test('a width that is not known yet still yields a usable layout', () {
      expect(PhotoGridLayout.forWidth(0).columns, 3);
    });

    test('the height of a month follows from its count', () {
      const layout = PhotoGridLayout(columns: 4, tileExtent: 100, spacing: 2, headerHeight: 48);
      expect(layout.rowsFor(0), 0);
      expect(layout.rowsFor(1), 1);
      expect(layout.rowsFor(4), 1);
      expect(layout.rowsFor(5), 2);
      expect(layout.gridHeight(5), 202); // two rows and the gap between them
      expect(layout.sectionHeight(5), 250);
      expect(layout.sectionHeight(0), 48);
    });

    test('a month can be jumped to without loading the months before it', () {
      const layout = PhotoGridLayout(columns: 4, tileExtent: 100, spacing: 2, headerHeight: 48);
      final counts = [5, 1, 9];
      expect(layout.offsetOfSection(counts, 0), 0);
      expect(layout.offsetOfSection(counts, 1), 250);
      expect(layout.offsetOfSection(counts, 2), 250 + 148);
      // And back: which month an offset is in.
      expect(layout.sectionAt(counts, 0), 0);
      expect(layout.sectionAt(counts, 249), 0);
      expect(layout.sectionAt(counts, 250), 1);
      expect(layout.sectionAt(counts, 99999), 2);
    });
  });

  group('map clusters', () {
    test('the cell halves with every zoom level, like the server groups them', () {
      expect(photoClusterCell(0), 90);
      expect(photoClusterCell(1), 45);
      expect(photoClusterCell(10), closeTo(360 / 1024 / 4, 1e-12));
    });

    test('the bounds of a marker are the cell its point falls in', () {
      final bounds = photoClusterBounds(52.09, 5.12, 2); // cell = 22.5°
      expect(bounds.south, 45);
      expect(bounds.north, 67.5);
      expect(bounds.west, 0);
      expect(bounds.east, 22.5);
      // South of the equator and west of Greenwich the cell is the one below/left.
      final negative = photoClusterBounds(-1, -1, 2);
      expect(negative.south, -22.5);
      expect(negative.west, -22.5);
    });
  });
}
