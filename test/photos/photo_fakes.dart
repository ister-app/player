import 'package:player/graphql/fragmentPhoto.graphql.dart';
import 'package:player/graphql/fragmentPhotoAlbum.graphql.dart';
import 'package:player/graphql/fragmentPhotoDetail.graphql.dart';
import 'package:player/graphql/photoQueries.graphql.dart';
import 'package:player/graphql/schema.graphql.dart';
import 'package:player/utils/photos/PhotoService.dart';

/// A photo without a preview, so no test ever fetches an image.
Fragment$fragmentPhoto photo(
  String id,
  String takenAt, {
  Enum$PhotoKind kind = Enum$PhotoKind.IMAGE,
  bool favorite = false,
}) =>
    Fragment$fragmentPhoto(
      id: id,
      kind: kind,
      takenAt: takenAt,
      favorite: favorite,
      nodeUrl: 'http://node',
      hasPreview: false,
      fileName: '$id.jpg',
    );

Fragment$fragmentPhotoAlbum albumOf(
  String id,
  String name, {
  bool isOwner = true,
  Enum$PhotoAlbumRole? role,
  List<({String id, String name, Enum$PhotoAlbumRole role})> members = const [],
  int photoCount = 0,
}) {
  final canContribute = isOwner || role == Enum$PhotoAlbumRole.CONTRIBUTOR || role == Enum$PhotoAlbumRole.MANAGER;
  final canManage = isOwner || role == Enum$PhotoAlbumRole.MANAGER;
  return Fragment$fragmentPhotoAlbum(
    id: id,
    name: name,
    isOwner: isOwner,
    role: role,
    canContribute: canContribute,
    canManage: canManage,
    photoCount: photoCount,
    createdAt: '2024-01-01T00:00:00Z',
    owner: Fragment$fragmentPhotoAlbum$owner(id: 'owner', name: 'Anna'),
    members: [
      for (final member in members)
        Fragment$fragmentPhotoAlbum$members(
          role: member.role,
          user: Fragment$fragmentPhotoAlbum$members$user(id: member.id, name: member.name),
        ),
    ],
  );
}

/// An in-memory photo server: the photos live in [library], grouped by month
/// on demand, and every mutation is recorded in [calls].
class FakePhotoService extends PhotoService {
  FakePhotoService(List<Fragment$fragmentPhoto> photos) : library = List.of(photos), super.forTest();

  List<Fragment$fragmentPhoto> library;
  final List<String> calls = [];
  final Set<String> trashed = {};
  List<Fragment$fragmentPhotoAlbum> albumList = [];

  /// Months whose fetch fails once.
  final Set<String> failingMonths = {};
  bool failBuckets = false;
  int bucketRequests = 0;
  final List<String> monthRequests = [];

  /// Ids the server refuses to trash (not the caller's to delete).
  final Set<String> undeletable = {};

  List<Fragment$fragmentPhoto> _visible(Input$PhotoFilterInput? filter) {
    final trash = filter?.scope == Enum$PhotoScope.TRASH;
    return library.where((p) => trashed.contains(p.id) == trash).where((p) {
      if (filter?.favorite == true && !p.favorite) return false;
      return true;
    }).toList()
      ..sort((a, b) => b.takenAt.compareTo(a.takenAt));
  }

  @override
  Future<Query$photoConfig$photoConfig> config(String serverName) async => Query$photoConfig$photoConfig(
        available: true,
        uploadNodeUrl: 'http://node',
        placesEnabled: false,
        trashRetentionDays: 30,
      );

  @override
  Future<List<Query$photoTimelineBuckets$photoTimelineBuckets>> buckets(
      String serverName, Input$PhotoFilterInput? filter) async {
    bucketRequests++;
    if (failBuckets) throw PhotoServiceException('down');
    final counts = <String, int>{};
    for (final p in _visible(filter)) {
      counts.update(p.takenAt.substring(0, 7), (c) => c + 1, ifAbsent: () => 1);
    }
    return [
      for (final month in counts.keys.toList()..sort((a, b) => b.compareTo(a)))
        Query$photoTimelineBuckets$photoTimelineBuckets(month: month, count: counts[month]!),
    ];
  }

  @override
  Future<List<Fragment$fragmentPhoto>> month(String serverName, Input$PhotoFilterInput? filter, String month) async {
    monthRequests.add(month);
    if (failingMonths.remove(month)) throw PhotoServiceException('down');
    return _visible(filter).where((p) => p.takenAt.startsWith(month)).toList();
  }

  @override
  Future<List<Fragment$fragmentPhoto>> recent(String serverName,
          {Input$PhotoFilterInput? filter, int limit = 30}) async =>
      _visible(filter).take(limit).toList();

  @override
  Future<Fragment$fragmentPhotoDetail?> detail(String serverName, String id) async {
    final p = library.where((p) => p.id == id).firstOrNull;
    if (p == null) return null;
    return Fragment$fragmentPhotoDetail(
      id: p.id,
      kind: p.kind,
      takenAt: p.takenAt,
      favorite: p.favorite,
      nodeUrl: p.nodeUrl,
      hasPreview: p.hasPreview,
      fileName: p.fileName,
      folder: 'anna/2024',
      sizeBytes: 2500000,
      browserDecodable: true,
      canDelete: true,
      width: 4000,
      height: 3000,
      make: 'Canon',
      model: 'EOS R6',
      albums: [],
    );
  }

  @override
  Future<void> setFavorite(String serverName, List<String> ids, bool favorite) async {
    calls.add('favorite:${ids.join(',')}:$favorite');
    library = [for (final p in library) ids.contains(p.id) ? p.copyWith(favorite: favorite) : p];
  }

  @override
  Future<List<String>> trash(String serverName, List<String> ids) async {
    final done = ids.where((id) => !undeletable.contains(id)).toList();
    calls.add('trash:${done.join(',')}');
    trashed.addAll(done);
    notifyChanged();
    return done;
  }

  @override
  Future<List<String>> restore(String serverName, List<String> ids) async {
    calls.add('restore:${ids.join(',')}');
    trashed.removeAll(ids);
    notifyChanged();
    return ids;
  }

  @override
  Future<int> purge(String serverName, [List<String>? ids]) async {
    final gone = ids ?? trashed.toList();
    calls.add('purge:${ids == null ? '*' : ids.join(',')}');
    library = library.where((p) => !gone.contains(p.id)).toList();
    trashed.removeAll(gone);
    notifyChanged();
    return gone.length;
  }

  @override
  Future<List<Fragment$fragmentPhotoAlbum>> albums(String serverName) async => albumList;

  @override
  Future<Fragment$fragmentPhotoAlbum?> album(String serverName, String id) async =>
      albumList.where((a) => a.id == id).firstOrNull;

  @override
  Future<Fragment$fragmentPhotoAlbum> createAlbum(String serverName, String name) async {
    calls.add('createAlbum:$name');
    final created = albumOf('album-${albumList.length + 1}', name);
    albumList = [...albumList, created];
    return created;
  }

  @override
  Future<int> addToAlbum(String serverName, String albumId, List<String> photoIds) async {
    calls.add('addToAlbum:$albumId:${photoIds.join(',')}');
    return photoIds.length;
  }

  @override
  Future<int> removeFromAlbum(String serverName, String albumId, List<String> photoIds) async {
    calls.add('removeFromAlbum:$albumId:${photoIds.join(',')}');
    return photoIds.length;
  }

  @override
  Future<bool> setAlbumMember(String serverName, String albumId, String userId, Enum$PhotoAlbumRole? role) async {
    calls.add('member:$albumId:$userId:${role?.name}');
    albumList = [
      for (final a in albumList)
        if (a.id != albumId)
          a
        else
          a.copyWith(members: [
            for (final m in a.members)
              if (m.user.id != userId) m,
            if (role != null)
              Fragment$fragmentPhotoAlbum$members(
                  role: role, user: Fragment$fragmentPhotoAlbum$members$user(id: userId, name: 'Bob')),
          ]),
    ];
    return true;
  }
}
