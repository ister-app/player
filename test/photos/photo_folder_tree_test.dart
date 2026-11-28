import 'package:flutter_test/flutter_test.dart';
import 'package:player/components/photos/PhotoFoldersView.dart';
import 'package:player/graphql/photoQueries.graphql.dart';

Query$photoFolders$photoFolders _folder(String path, int count, {String directory = 'dir'}) =>
    Query$photoFolders$photoFolders(directoryId: directory, path: path, count: count);

void main() {
  test('levels that hold no photos themselves are made up so the tree can be walked', () {
    final roots = buildPhotoFolderTree([
      _folder('anna/2024/05', 3),
      _folder('anna/2024/06', 2),
      _folder('anna/scans', 4),
    ]);
    expect(roots, hasLength(1));
    final anna = roots.single.children.single;
    expect(anna.name, 'anna');
    expect(anna.ownCount, 0);
    expect(anna.totalCount, 9, reason: 'counts add up through every level');
    expect(anna.children.map((c) => c.name), ['2024', 'scans']);
    final year = anna.children.first;
    expect(year.totalCount, 5);
    expect(year.children.map((c) => '${c.name}:${c.ownCount}'), ['05:3', '06:2']);
  });

  test('photos loose in the directory root belong to the root node', () {
    final roots = buildPhotoFolderTree([_folder('', 2), _folder('anna', 1)]);
    expect(roots.single.ownCount, 2);
    expect(roots.single.totalCount, 3);
    expect(roots.single.children.single.path, 'anna');
  });

  test('two directories are two trees, even with the same folder names', () {
    final roots = buildPhotoFolderTree([
      _folder('anna', 1, directory: 'disk-a'),
      _folder('anna', 5, directory: 'disk-b'),
    ]);
    expect(roots, hasLength(2));
    expect(roots.map((r) => r.children.single.totalCount), [1, 5]);
  });

  test('siblings are sorted without regard to case', () {
    final roots = buildPhotoFolderTree([_folder('b', 1), _folder('A', 1), _folder('c', 1)]);
    expect(roots.single.children.map((c) => c.name), ['A', 'b', 'c']);
  });
}
