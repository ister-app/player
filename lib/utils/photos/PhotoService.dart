import 'package:flutter/foundation.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:player/graphql/fragmentPhoto.graphql.dart';
import 'package:player/graphql/fragmentPhotoAlbum.graphql.dart';
import 'package:player/graphql/fragmentPhotoDetail.graphql.dart';
import 'package:player/graphql/photoMutations.graphql.dart';
import 'package:player/graphql/photoQueries.graphql.dart';
import 'package:player/graphql/schema.graphql.dart';

import '../ClientManager.dart';
import '../LoggerService.dart';

/// A photo request the server did not answer. Pages show `QueryErrorView` for
/// it; mutations surface it in a snackbar.
class PhotoServiceException implements Exception {
  PhotoServiceException(this.cause);

  final Object? cause;

  @override
  String toString() => 'PhotoServiceException: $cause';
}

/// The GraphQL side of photos, for one server per call.
///
/// Everything is fetched `noCache` on purpose. A month of a timeline is
/// thousands of rows; writing those into the normalized (and disk-backed)
/// GraphQL cache would cost a deep compare of every watched query per write
/// and fill the cache with entities no other page ever reads. The photo pages
/// keep what they loaded in their own controllers instead.
class PhotoService {
  PhotoService._();

  /// For a fake in tests: subclass and override what the test needs.
  @visibleForTesting
  PhotoService.forTest();

  static final PhotoService instance = PhotoService._();

  /// Bumped whenever something changed that lists should reload for (an
  /// upload finished, photos were trashed or restored, an album changed).
  /// Views listen and refresh; nothing is pushed by the server.
  final ValueNotifier<int> revision = ValueNotifier(0);

  final Map<String, Future<Query$photoConfig$photoConfig>> _config = {};

  void notifyChanged() => revision.value++;

  GraphQLClient _client(String serverName) =>
      ClientManager.getClientForUrl(serverName).value;

  Future<Map<String, dynamic>> _query(String serverName, QueryOptions options) async {
    final result = await _client(serverName).query(options);
    if (result.hasException || result.data == null) {
      LoggerService().logger.e(result.exception);
      throw PhotoServiceException(result.exception);
    }
    return result.data!;
  }

  Future<Map<String, dynamic>> _mutate(String serverName, MutationOptions options) async {
    final result = await _client(serverName).mutate(options);
    if (result.hasException || result.data == null) {
      LoggerService().logger.e(result.exception);
      throw PhotoServiceException(result.exception);
    }
    return result.data!;
  }

  // ---- queries -----------------------------------------------------------------

  /// What this server offers for photos. Asked once per server per run; a
  /// failure is not remembered, so the next caller asks again.
  Future<Query$photoConfig$photoConfig> config(String serverName) {
    return _config.putIfAbsent(serverName, () async {
      try {
        final data = await _query(serverName, QueryOptions(
          document: documentNodeQueryphotoConfig,
          fetchPolicy: FetchPolicy.noCache,
        ));
        return Query$photoConfig.fromJson(data).photoConfig;
      } catch (_) {
        _config.remove(serverName); // ignore: unawaited_futures
        rethrow;
      }
    });
  }

  Future<List<Query$photoTimelineBuckets$photoTimelineBuckets>> buckets(
      String serverName, Input$PhotoFilterInput? filter) async {
    final data = await _query(serverName, QueryOptions(
      document: documentNodeQueryphotoTimelineBuckets,
      variables: Variables$Query$photoTimelineBuckets(filter: filter).toJson(),
      fetchPolicy: FetchPolicy.noCache,
    ));
    return Query$photoTimelineBuckets.fromJson(data).photoTimelineBuckets;
  }

  Future<List<Fragment$fragmentPhoto>> month(
      String serverName, Input$PhotoFilterInput? filter, String month) async {
    final data = await _query(serverName, QueryOptions(
      document: documentNodeQueryphotoTimeline,
      variables: Variables$Query$photoTimeline(filter: filter, month: month).toJson(),
      fetchPolicy: FetchPolicy.noCache,
    ));
    return Query$photoTimeline.fromJson(data).photoTimeline;
  }

  Future<List<Fragment$fragmentPhoto>> recent(String serverName,
      {Input$PhotoFilterInput? filter, int limit = 30}) async {
    final data = await _query(serverName, QueryOptions(
      document: documentNodeQueryrecentPhotos,
      variables: Variables$Query$recentPhotos(filter: filter, limit: limit).toJson(),
      fetchPolicy: FetchPolicy.noCache,
    ));
    return Query$recentPhotos.fromJson(data).recentPhotos;
  }

  /// One photo with everything the info sheet shows; null when it is gone or
  /// not the caller's to see.
  Future<Fragment$fragmentPhotoDetail?> detail(String serverName, String id) async {
    final data = await _query(serverName, QueryOptions(
      document: documentNodeQueryphotoDetail,
      variables: Variables$Query$photoDetail(id: id).toJson(),
      fetchPolicy: FetchPolicy.noCache,
    ));
    return Query$photoDetail.fromJson(data).photo;
  }

  Future<List<Query$photoFolders$photoFolders>> folders(
      String serverName, Enum$PhotoScope scope) async {
    final data = await _query(serverName, QueryOptions(
      document: documentNodeQueryphotoFolders,
      variables: Variables$Query$photoFolders(scope: scope).toJson(),
      fetchPolicy: FetchPolicy.noCache,
    ));
    return Query$photoFolders.fromJson(data).photoFolders;
  }

  Future<List<Fragment$fragmentPhotoAlbum>> albums(String serverName) async {
    final data = await _query(serverName, QueryOptions(
      document: documentNodeQueryphotoAlbums,
      fetchPolicy: FetchPolicy.noCache,
    ));
    return Query$photoAlbums.fromJson(data).photoAlbums;
  }

  Future<Fragment$fragmentPhotoAlbum?> album(String serverName, String id) async {
    final data = await _query(serverName, QueryOptions(
      document: documentNodeQueryphotoAlbum,
      variables: Variables$Query$photoAlbum(id: id).toJson(),
      fetchPolicy: FetchPolicy.noCache,
    ));
    return Query$photoAlbum.fromJson(data).photoAlbum;
  }

  Future<List<Query$photoPlaces$photoPlaces>> places(
      String serverName, Input$PhotoFilterInput? filter) async {
    final data = await _query(serverName, QueryOptions(
      document: documentNodeQueryphotoPlaces,
      variables: Variables$Query$photoPlaces(filter: filter).toJson(),
      fetchPolicy: FetchPolicy.noCache,
    ));
    return Query$photoPlaces.fromJson(data).photoPlaces;
  }

  Future<List<Query$photoMapClusters$photoMapClusters>> clusters(
      String serverName, Input$PhotoFilterInput? filter, int zoom) async {
    final data = await _query(serverName, QueryOptions(
      document: documentNodeQueryphotoMapClusters,
      variables: Variables$Query$photoMapClusters(filter: filter, zoom: zoom).toJson(),
      fetchPolicy: FetchPolicy.noCache,
    ));
    return Query$photoMapClusters.fromJson(data).photoMapClusters;
  }

  Future<List<Query$photoRoots$photoRoots>> roots(String serverName) async {
    final data = await _query(serverName, QueryOptions(
      document: documentNodeQueryphotoRoots,
      fetchPolicy: FetchPolicy.noCache,
    ));
    return Query$photoRoots.fromJson(data).photoRoots;
  }

  // ---- mutations ---------------------------------------------------------------

  Future<void> setFavorite(String serverName, List<String> ids, bool favorite) async {
    await _mutate(serverName, MutationOptions(
      document: documentNodeMutationsetPhotoFavorite,
      variables: Variables$Mutation$setPhotoFavorite(ids: ids, favorite: favorite).toJson(),
      fetchPolicy: FetchPolicy.noCache,
    ));
  }

  /// The ids that really went to the trash — the server skips what the caller
  /// may not delete.
  Future<List<String>> trash(String serverName, List<String> ids) async {
    final data = await _mutate(serverName, MutationOptions(
      document: documentNodeMutationtrashPhotos,
      variables: Variables$Mutation$trashPhotos(ids: ids).toJson(),
      fetchPolicy: FetchPolicy.noCache,
    ));
    notifyChanged();
    return Mutation$trashPhotos.fromJson(data).trashPhotos;
  }

  Future<List<String>> restore(String serverName, List<String> ids) async {
    final data = await _mutate(serverName, MutationOptions(
      document: documentNodeMutationrestorePhotos,
      variables: Variables$Mutation$restorePhotos(ids: ids).toJson(),
      fetchPolicy: FetchPolicy.noCache,
    ));
    notifyChanged();
    return Mutation$restorePhotos.fromJson(data).restorePhotos;
  }

  /// Deletes trashed photos for good; without [ids] the whole trash.
  Future<int> purge(String serverName, [List<String>? ids]) async {
    final data = await _mutate(serverName, MutationOptions(
      document: documentNodeMutationpurgePhotos,
      variables: Variables$Mutation$purgePhotos(ids: ids).toJson(),
      fetchPolicy: FetchPolicy.noCache,
    ));
    notifyChanged();
    return Mutation$purgePhotos.fromJson(data).purgePhotos;
  }

  Future<Fragment$fragmentPhotoAlbum> createAlbum(String serverName, String name) async {
    final data = await _mutate(serverName, MutationOptions(
      document: documentNodeMutationcreatePhotoAlbum,
      variables: Variables$Mutation$createPhotoAlbum(name: name).toJson(),
      fetchPolicy: FetchPolicy.noCache,
    ));
    notifyChanged();
    return Mutation$createPhotoAlbum.fromJson(data).createPhotoAlbum;
  }

  Future<void> renameAlbum(String serverName, String id, String name) async {
    await _mutate(serverName, MutationOptions(
      document: documentNodeMutationrenamePhotoAlbum,
      variables: Variables$Mutation$renamePhotoAlbum(id: id, name: name).toJson(),
      fetchPolicy: FetchPolicy.noCache,
    ));
    notifyChanged();
  }

  Future<bool> deleteAlbum(String serverName, String id) async {
    final data = await _mutate(serverName, MutationOptions(
      document: documentNodeMutationdeletePhotoAlbum,
      variables: Variables$Mutation$deletePhotoAlbum(id: id).toJson(),
      fetchPolicy: FetchPolicy.noCache,
    ));
    notifyChanged();
    return Mutation$deletePhotoAlbum.fromJson(data).deletePhotoAlbum;
  }

  Future<void> setAlbumCover(String serverName, String id, String? photoId) async {
    await _mutate(serverName, MutationOptions(
      document: documentNodeMutationsetPhotoAlbumCover,
      variables: Variables$Mutation$setPhotoAlbumCover(id: id, photoId: photoId).toJson(),
      fetchPolicy: FetchPolicy.noCache,
    ));
    notifyChanged();
  }

  /// How many of [photoIds] were new to the album.
  Future<int> addToAlbum(String serverName, String albumId, List<String> photoIds) async {
    final data = await _mutate(serverName, MutationOptions(
      document: documentNodeMutationaddPhotosToAlbum,
      variables: Variables$Mutation$addPhotosToAlbum(albumId: albumId, photoIds: photoIds).toJson(),
      fetchPolicy: FetchPolicy.noCache,
    ));
    notifyChanged();
    return Mutation$addPhotosToAlbum.fromJson(data).addPhotosToAlbum;
  }

  Future<int> removeFromAlbum(String serverName, String albumId, List<String> photoIds) async {
    final data = await _mutate(serverName, MutationOptions(
      document: documentNodeMutationremovePhotosFromAlbum,
      variables:
          Variables$Mutation$removePhotosFromAlbum(albumId: albumId, photoIds: photoIds).toJson(),
      fetchPolicy: FetchPolicy.noCache,
    ));
    notifyChanged();
    return Mutation$removePhotosFromAlbum.fromJson(data).removePhotosFromAlbum;
  }

  /// A null [role] removes the member.
  Future<bool> setAlbumMember(
      String serverName, String albumId, String userId, Enum$PhotoAlbumRole? role) async {
    final data = await _mutate(serverName, MutationOptions(
      document: documentNodeMutationsetPhotoAlbumMember,
      variables: Variables$Mutation$setPhotoAlbumMember(albumId: albumId, userId: userId, role: role)
          .toJson(),
      fetchPolicy: FetchPolicy.noCache,
    ));
    return Mutation$setPhotoAlbumMember.fromJson(data).setPhotoAlbumMember;
  }

  Future<bool> leaveAlbum(String serverName, String albumId) async {
    final data = await _mutate(serverName, MutationOptions(
      document: documentNodeMutationleavePhotoAlbum,
      variables: Variables$Mutation$leavePhotoAlbum(albumId: albumId).toJson(),
      fetchPolicy: FetchPolicy.noCache,
    ));
    notifyChanged();
    return Mutation$leavePhotoAlbum.fromJson(data).leavePhotoAlbum;
  }

  Future<void> setRootOwner(String serverName, String rootId,
      {String? userId, bool visibleToAll = false}) async {
    await _mutate(serverName, MutationOptions(
      document: documentNodeMutationsetPhotoRootOwner,
      variables: Variables$Mutation$setPhotoRootOwner(
              rootId: rootId, userId: userId, visibleToAll: visibleToAll)
          .toJson(),
      fetchPolicy: FetchPolicy.noCache,
    ));
    notifyChanged();
  }

  @visibleForTesting
  void resetForTest() {
    _config.clear();
    revision.value = 0;
  }
}
