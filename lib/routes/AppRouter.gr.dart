// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'dart:async' as _i54;

import 'package:auto_route/auto_route.dart' as _i50;
import 'package:collection/collection.dart' as _i66;
import 'package:flutter/foundation.dart' as _i52;
import 'package:material_ui/material_ui.dart' as _i51;
import 'package:player/components/upload/GameUploadTarget.dart' as _i56;
import 'package:player/graphql/schema.graphql.dart' as _i65;
import 'package:player/pages/AddServerPage.dart' as _i1;
import 'package:player/pages/AdminLibrariesPage.dart' as _i2;
import 'package:player/pages/AdminUploadPage.dart' as _i3;
import 'package:player/pages/AdminUserAccessPage.dart' as _i4;
import 'package:player/pages/AdminUsersPage.dart' as _i5;
import 'package:player/pages/AlbumPage.dart' as _i6;
import 'package:player/pages/ArtworkPickerPage.dart' as _i7;
import 'package:player/pages/BackgroundSettingsPage.dart' as _i8;
import 'package:player/pages/BookPage.dart' as _i9;
import 'package:player/pages/CastListPage.dart' as _i10;
import 'package:player/pages/ComicReaderPage.dart' as _i11;
import 'package:player/pages/DownloadSettingsPage.dart' as _i12;
import 'package:player/pages/DownloadsPage.dart' as _i13;
import 'package:player/pages/GamePage.dart' as _i14;
import 'package:player/pages/GameSettingsPage.dart' as _i15;
import 'package:player/pages/GameUploadCandidatesPage.dart' as _i16;
import 'package:player/pages/HomePage.dart' as _i17;
import 'package:player/pages/LocalVideoPage.dart' as _i18;
import 'package:player/pages/MediaListPage.dart' as _i19;
import 'package:player/pages/MoviePage.dart' as _i20;
import 'package:player/pages/MusicPlayerPage.dart' as _i21;
import 'package:player/pages/OfflineReaderPage.dart' as _i22;
import 'package:player/pages/PersonPage.dart' as _i23;
import 'package:player/pages/PlaylistListPage.dart' as _i24;
import 'package:player/pages/PlaylistPage.dart' as _i25;
import 'package:player/pages/PodcastPage.dart' as _i26;
import 'package:player/pages/ReaderPage.dart' as _i27;
import 'package:player/pages/RelatedShowsPage.dart' as _i28;
import 'package:player/pages/RemoteControlPage.dart' as _i29;
import 'package:player/pages/SearchPage.dart' as _i30;
import 'package:player/pages/SeriesPage.dart' as _i31;
import 'package:player/pages/ServerDownloadsPages.dart' as _i32;
import 'package:player/pages/ServerHomeContentPage.dart' as _i33;
import 'package:player/pages/ServerHomeOverviewPage.dart' as _i34;
import 'package:player/pages/ServerHomePage.dart' as _i35;
import 'package:player/pages/ServerNodePage.dart' as _i36;
import 'package:player/pages/ServerNowPlayingPage.dart' as _i37;
import 'package:player/pages/ServerSettingsAboutPage.dart' as _i38;
import 'package:player/pages/ServerSettingsClusterPage.dart' as _i39;
import 'package:player/pages/ServerSettingsDevicesPage.dart' as _i40;
import 'package:player/pages/ServerSettingsLanguagePage.dart' as _i41;
import 'package:player/pages/ServerSettingsPage.dart' as _i42;
import 'package:player/pages/ServerSettingsPlaybackPage.dart' as _i43;
import 'package:player/pages/ServerSettingsSharingPage.dart' as _i44;
import 'package:player/pages/ShowEpisodePage.dart' as _i45;
import 'package:player/pages/ShowHomePage.dart' as _i46;
import 'package:player/pages/ShowOverviewContentPage.dart' as _i47;
import 'package:player/pages/ShowOverviewPage.dart' as _i48;
import 'package:player/pages/SleepTimerSettingsPage.dart' as _i49;
import 'package:player/utils/activity/ActivityPresenceService.dart' as _i63;
import 'package:player/utils/artwork/ArtworkAdminApi.dart' as _i62;
import 'package:player/utils/games/steam/SteamLibraryLocator.dart' as _i64;
import 'package:player/utils/upload/GameFoundProbe.dart' as _i57;
import 'package:player/utils/upload/games/GameLibraryIndex.dart' as _i59;
import 'package:player/utils/upload/games/GameSourceMaterialiser.dart' as _i61;
import 'package:player/utils/upload/games/GameUploadBatch.dart' as _i60;
import 'package:player/utils/upload/UploadApi.dart' as _i53;
import 'package:player/utils/upload/UploadModels.dart' as _i58;
import 'package:player/utils/upload/UploadSource.dart' as _i55;

/// generated route for
/// [_i1.AddServerPage]
class AddServerRoute extends _i50.PageRouteInfo<AddServerRouteArgs> {
  AddServerRoute({
    _i51.Key? key,
    bool firstRun = false,
    List<_i50.PageRouteInfo>? children,
  }) : super(
         AddServerRoute.name,
         args: AddServerRouteArgs(key: key, firstRun: firstRun),
         initialChildren: children,
       );

  static const String name = 'AddServerRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<AddServerRouteArgs>(
        orElse: () => const AddServerRouteArgs(),
      );
      return _i1.AddServerPage(key: args.key, firstRun: args.firstRun);
    },
  );
}

class AddServerRouteArgs {
  const AddServerRouteArgs({this.key, this.firstRun = false});

  final _i51.Key? key;

  final bool firstRun;

  @override
  String toString() {
    return 'AddServerRouteArgs{key: $key, firstRun: $firstRun}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AddServerRouteArgs) return false;
    return key == other.key && firstRun == other.firstRun;
  }

  @override
  int get hashCode => key.hashCode ^ firstRun.hashCode;
}

/// generated route for
/// [_i2.AdminLibrariesPage]
class AdminLibrariesRoute extends _i50.PageRouteInfo<AdminLibrariesRouteArgs> {
  AdminLibrariesRoute({_i51.Key? key, List<_i50.PageRouteInfo>? children})
    : super(
        AdminLibrariesRoute.name,
        args: AdminLibrariesRouteArgs(key: key),
        initialChildren: children,
      );

  static const String name = 'AdminLibrariesRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<AdminLibrariesRouteArgs>(
        orElse: () => AdminLibrariesRouteArgs(),
      );
      return _i2.AdminLibrariesPage(
        key: args.key,
        serverName: pathParams.getString('serverName'),
      );
    },
  );
}

class AdminLibrariesRouteArgs {
  const AdminLibrariesRouteArgs({this.key});

  final _i51.Key? key;

  @override
  String toString() {
    return 'AdminLibrariesRouteArgs{key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AdminLibrariesRouteArgs) return false;
    return key == other.key;
  }

  @override
  int get hashCode => key.hashCode;
}

/// generated route for
/// [_i3.AdminUploadPage]
class AdminUploadRoute extends _i50.PageRouteInfo<AdminUploadRouteArgs> {
  AdminUploadRoute({
    _i52.Key? key,
    bool resume = false,
    _i53.UploadApi? api,
    _i54.Future<_i55.UploadSourceFolder?> Function()? pickFolder,
    _i54.Future<List<_i56.GamePlatformOption>> Function()? loadPlatforms,
    _i57.GameLookup? findGame,
    Duration gameProbeInterval = const Duration(seconds: 5),
    Duration gameProbePatience = const Duration(minutes: 2),
    _i54.Future<_i16.GameUploadSelection?> Function(
      _i58.UploadDirectory,
      List<_i56.GamePlatformOption>,
    )?
    pickCandidates,
    _i59.GameLibraryIndexLoader? indexLoader,
    _i60.GameUploadRunnerFactory? runnerFactory,
    _i61.GameSourceMaterialiser? materialiser,
    _i54.Future<_i55.UploadSourceFolder?> Function(String)? reopenFolder,
    List<_i50.PageRouteInfo>? children,
  }) : super(
         AdminUploadRoute.name,
         args: AdminUploadRouteArgs(
           key: key,
           resume: resume,
           api: api,
           pickFolder: pickFolder,
           loadPlatforms: loadPlatforms,
           findGame: findGame,
           gameProbeInterval: gameProbeInterval,
           gameProbePatience: gameProbePatience,
           pickCandidates: pickCandidates,
           indexLoader: indexLoader,
           runnerFactory: runnerFactory,
           materialiser: materialiser,
           reopenFolder: reopenFolder,
         ),
         rawQueryParams: {'resume': resume},
         initialChildren: children,
       );

  static const String name = 'AdminUploadRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final queryParams = data.queryParams;
      final args = data.argsAs<AdminUploadRouteArgs>(
        orElse: () =>
            AdminUploadRouteArgs(resume: queryParams.getBool('resume', false)),
      );
      return _i3.AdminUploadPage(
        key: args.key,
        serverName: pathParams.getString('serverName'),
        resume: args.resume,
        api: args.api,
        pickFolder: args.pickFolder,
        loadPlatforms: args.loadPlatforms,
        findGame: args.findGame,
        gameProbeInterval: args.gameProbeInterval,
        gameProbePatience: args.gameProbePatience,
        pickCandidates: args.pickCandidates,
        indexLoader: args.indexLoader,
        runnerFactory: args.runnerFactory,
        materialiser: args.materialiser,
        reopenFolder: args.reopenFolder,
      );
    },
  );
}

class AdminUploadRouteArgs {
  const AdminUploadRouteArgs({
    this.key,
    this.resume = false,
    this.api,
    this.pickFolder,
    this.loadPlatforms,
    this.findGame,
    this.gameProbeInterval = const Duration(seconds: 5),
    this.gameProbePatience = const Duration(minutes: 2),
    this.pickCandidates,
    this.indexLoader,
    this.runnerFactory,
    this.materialiser,
    this.reopenFolder,
  });

  final _i52.Key? key;

  final bool resume;

  final _i53.UploadApi? api;

  final _i54.Future<_i55.UploadSourceFolder?> Function()? pickFolder;

  final _i54.Future<List<_i56.GamePlatformOption>> Function()? loadPlatforms;

  final _i57.GameLookup? findGame;

  final Duration gameProbeInterval;

  final Duration gameProbePatience;

  final _i54.Future<_i16.GameUploadSelection?> Function(
    _i58.UploadDirectory,
    List<_i56.GamePlatformOption>,
  )?
  pickCandidates;

  final _i59.GameLibraryIndexLoader? indexLoader;

  final _i60.GameUploadRunnerFactory? runnerFactory;

  final _i61.GameSourceMaterialiser? materialiser;

  final _i54.Future<_i55.UploadSourceFolder?> Function(String)? reopenFolder;

  @override
  String toString() {
    return 'AdminUploadRouteArgs{key: $key, resume: $resume, api: $api, pickFolder: $pickFolder, loadPlatforms: $loadPlatforms, findGame: $findGame, gameProbeInterval: $gameProbeInterval, gameProbePatience: $gameProbePatience, pickCandidates: $pickCandidates, indexLoader: $indexLoader, runnerFactory: $runnerFactory, materialiser: $materialiser, reopenFolder: $reopenFolder}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AdminUploadRouteArgs) return false;
    return key == other.key &&
        resume == other.resume &&
        api == other.api &&
        findGame == other.findGame &&
        gameProbeInterval == other.gameProbeInterval &&
        gameProbePatience == other.gameProbePatience &&
        indexLoader == other.indexLoader &&
        runnerFactory == other.runnerFactory &&
        materialiser == other.materialiser;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      resume.hashCode ^
      api.hashCode ^
      findGame.hashCode ^
      gameProbeInterval.hashCode ^
      gameProbePatience.hashCode ^
      indexLoader.hashCode ^
      runnerFactory.hashCode ^
      materialiser.hashCode;
}

/// generated route for
/// [_i4.AdminUserAccessPage]
class AdminUserAccessRoute
    extends _i50.PageRouteInfo<AdminUserAccessRouteArgs> {
  AdminUserAccessRoute({
    _i51.Key? key,
    required String userId,
    String? userName,
    List<_i50.PageRouteInfo>? children,
  }) : super(
         AdminUserAccessRoute.name,
         args: AdminUserAccessRouteArgs(
           key: key,
           userId: userId,
           userName: userName,
         ),
         rawPathParams: {'userId': userId},
         rawQueryParams: {'userName': userName},
         initialChildren: children,
       );

  static const String name = 'AdminUserAccessRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final queryParams = data.queryParams;
      final args = data.argsAs<AdminUserAccessRouteArgs>(
        orElse: () => AdminUserAccessRouteArgs(
          userId: pathParams.getString('userId'),
          userName: queryParams.optString('userName'),
        ),
      );
      return _i4.AdminUserAccessPage(
        key: args.key,
        serverName: pathParams.getString('serverName'),
        userId: args.userId,
        userName: args.userName,
      );
    },
  );
}

class AdminUserAccessRouteArgs {
  const AdminUserAccessRouteArgs({
    this.key,
    required this.userId,
    this.userName,
  });

  final _i51.Key? key;

  final String userId;

  final String? userName;

  @override
  String toString() {
    return 'AdminUserAccessRouteArgs{key: $key, userId: $userId, userName: $userName}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AdminUserAccessRouteArgs) return false;
    return key == other.key &&
        userId == other.userId &&
        userName == other.userName;
  }

  @override
  int get hashCode => key.hashCode ^ userId.hashCode ^ userName.hashCode;
}

/// generated route for
/// [_i5.AdminUsersPage]
class AdminUsersRoute extends _i50.PageRouteInfo<AdminUsersRouteArgs> {
  AdminUsersRoute({_i51.Key? key, List<_i50.PageRouteInfo>? children})
    : super(
        AdminUsersRoute.name,
        args: AdminUsersRouteArgs(key: key),
        initialChildren: children,
      );

  static const String name = 'AdminUsersRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<AdminUsersRouteArgs>(
        orElse: () => AdminUsersRouteArgs(),
      );
      return _i5.AdminUsersPage(
        key: args.key,
        serverName: pathParams.getString('serverName'),
      );
    },
  );
}

class AdminUsersRouteArgs {
  const AdminUsersRouteArgs({this.key});

  final _i51.Key? key;

  @override
  String toString() {
    return 'AdminUsersRouteArgs{key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AdminUsersRouteArgs) return false;
    return key == other.key;
  }

  @override
  int get hashCode => key.hashCode;
}

/// generated route for
/// [_i6.AlbumPage]
class AlbumRoute extends _i50.PageRouteInfo<AlbumRouteArgs> {
  AlbumRoute({
    _i51.Key? key,
    required String albumId,
    String? playQueueId,
    String? trackId,
    List<_i50.PageRouteInfo>? children,
  }) : super(
         AlbumRoute.name,
         args: AlbumRouteArgs(
           key: key,
           albumId: albumId,
           playQueueId: playQueueId,
           trackId: trackId,
         ),
         rawPathParams: {'albumId': albumId},
         rawQueryParams: {'playQueueId': playQueueId, 'trackId': trackId},
         initialChildren: children,
       );

  static const String name = 'AlbumRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final queryParams = data.queryParams;
      final args = data.argsAs<AlbumRouteArgs>(
        orElse: () => AlbumRouteArgs(
          albumId: pathParams.getString('albumId'),
          playQueueId: queryParams.optString('playQueueId'),
          trackId: queryParams.optString('trackId'),
        ),
      );
      return _i6.AlbumPage(
        key: args.key,
        serverName: pathParams.getString('serverName'),
        albumId: args.albumId,
        playQueueId: args.playQueueId,
        trackId: args.trackId,
      );
    },
  );
}

class AlbumRouteArgs {
  const AlbumRouteArgs({
    this.key,
    required this.albumId,
    this.playQueueId,
    this.trackId,
  });

  final _i51.Key? key;

  final String albumId;

  final String? playQueueId;

  final String? trackId;

  @override
  String toString() {
    return 'AlbumRouteArgs{key: $key, albumId: $albumId, playQueueId: $playQueueId, trackId: $trackId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AlbumRouteArgs) return false;
    return key == other.key &&
        albumId == other.albumId &&
        playQueueId == other.playQueueId &&
        trackId == other.trackId;
  }

  @override
  int get hashCode =>
      key.hashCode ^ albumId.hashCode ^ playQueueId.hashCode ^ trackId.hashCode;
}

/// generated route for
/// [_i7.ArtworkPickerPage]
class ArtworkPickerRoute extends _i50.PageRouteInfo<ArtworkPickerRouteArgs> {
  ArtworkPickerRoute({
    _i51.Key? key,
    required String kind,
    required String id,
    String? title,
    String? initialType,
    String? frameMediaFileId,
    int? frameDurationMs,
    int? frameStartMs,
    _i62.ArtworkAdminApi? api,
    _i54.Future<_i62.PickedArtwork?> Function()? pickImage,
    List<_i50.PageRouteInfo>? children,
  }) : super(
         ArtworkPickerRoute.name,
         args: ArtworkPickerRouteArgs(
           key: key,
           kind: kind,
           id: id,
           title: title,
           initialType: initialType,
           frameMediaFileId: frameMediaFileId,
           frameDurationMs: frameDurationMs,
           frameStartMs: frameStartMs,
           api: api,
           pickImage: pickImage,
         ),
         rawPathParams: {'kind': kind, 'id': id},
         rawQueryParams: {
           'title': title,
           'type': initialType,
           'frameMediaFileId': frameMediaFileId,
           'frameDurationMs': frameDurationMs,
           'frameStartMs': frameStartMs,
         },
         initialChildren: children,
       );

  static const String name = 'ArtworkPickerRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final queryParams = data.queryParams;
      final args = data.argsAs<ArtworkPickerRouteArgs>(
        orElse: () => ArtworkPickerRouteArgs(
          kind: pathParams.getString('kind'),
          id: pathParams.getString('id'),
          title: queryParams.optString('title'),
          initialType: queryParams.optString('type'),
          frameMediaFileId: queryParams.optString('frameMediaFileId'),
          frameDurationMs: queryParams.optInt('frameDurationMs'),
          frameStartMs: queryParams.optInt('frameStartMs'),
        ),
      );
      return _i7.ArtworkPickerPage(
        key: args.key,
        serverName: pathParams.getString('serverName'),
        kind: args.kind,
        id: args.id,
        title: args.title,
        initialType: args.initialType,
        frameMediaFileId: args.frameMediaFileId,
        frameDurationMs: args.frameDurationMs,
        frameStartMs: args.frameStartMs,
        api: args.api,
        pickImage: args.pickImage,
      );
    },
  );
}

class ArtworkPickerRouteArgs {
  const ArtworkPickerRouteArgs({
    this.key,
    required this.kind,
    required this.id,
    this.title,
    this.initialType,
    this.frameMediaFileId,
    this.frameDurationMs,
    this.frameStartMs,
    this.api,
    this.pickImage,
  });

  final _i51.Key? key;

  final String kind;

  final String id;

  final String? title;

  final String? initialType;

  final String? frameMediaFileId;

  final int? frameDurationMs;

  final int? frameStartMs;

  final _i62.ArtworkAdminApi? api;

  final _i54.Future<_i62.PickedArtwork?> Function()? pickImage;

  @override
  String toString() {
    return 'ArtworkPickerRouteArgs{key: $key, kind: $kind, id: $id, title: $title, initialType: $initialType, frameMediaFileId: $frameMediaFileId, frameDurationMs: $frameDurationMs, frameStartMs: $frameStartMs, api: $api, pickImage: $pickImage}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ArtworkPickerRouteArgs) return false;
    return key == other.key &&
        kind == other.kind &&
        id == other.id &&
        title == other.title &&
        initialType == other.initialType &&
        frameMediaFileId == other.frameMediaFileId &&
        frameDurationMs == other.frameDurationMs &&
        frameStartMs == other.frameStartMs &&
        api == other.api;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      kind.hashCode ^
      id.hashCode ^
      title.hashCode ^
      initialType.hashCode ^
      frameMediaFileId.hashCode ^
      frameDurationMs.hashCode ^
      frameStartMs.hashCode ^
      api.hashCode;
}

/// generated route for
/// [_i8.BackgroundSettingsPage]
class BackgroundSettingsRoute extends _i50.PageRouteInfo<void> {
  const BackgroundSettingsRoute({List<_i50.PageRouteInfo>? children})
    : super(BackgroundSettingsRoute.name, initialChildren: children);

  static const String name = 'BackgroundSettingsRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      return const _i8.BackgroundSettingsPage();
    },
  );
}

/// generated route for
/// [_i9.BookPage]
class BookRoute extends _i50.PageRouteInfo<BookRouteArgs> {
  BookRoute({
    _i51.Key? key,
    required String bookId,
    String? playQueueId,
    List<_i50.PageRouteInfo>? children,
  }) : super(
         BookRoute.name,
         args: BookRouteArgs(
           key: key,
           bookId: bookId,
           playQueueId: playQueueId,
         ),
         rawPathParams: {'bookId': bookId},
         rawQueryParams: {'playQueueId': playQueueId},
         initialChildren: children,
       );

  static const String name = 'BookRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final queryParams = data.queryParams;
      final args = data.argsAs<BookRouteArgs>(
        orElse: () => BookRouteArgs(
          bookId: pathParams.getString('bookId'),
          playQueueId: queryParams.optString('playQueueId'),
        ),
      );
      return _i9.BookPage(
        key: args.key,
        serverName: pathParams.getString('serverName'),
        bookId: args.bookId,
        playQueueId: args.playQueueId,
      );
    },
  );
}

class BookRouteArgs {
  const BookRouteArgs({this.key, required this.bookId, this.playQueueId});

  final _i51.Key? key;

  final String bookId;

  final String? playQueueId;

  @override
  String toString() {
    return 'BookRouteArgs{key: $key, bookId: $bookId, playQueueId: $playQueueId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! BookRouteArgs) return false;
    return key == other.key &&
        bookId == other.bookId &&
        playQueueId == other.playQueueId;
  }

  @override
  int get hashCode => key.hashCode ^ bookId.hashCode ^ playQueueId.hashCode;
}

/// generated route for
/// [_i10.CastListPage]
class CastListRoute extends _i50.PageRouteInfo<CastListRouteArgs> {
  CastListRoute({
    _i51.Key? key,
    String? showId,
    String? movieId,
    String? episodeId,
    List<_i50.PageRouteInfo>? children,
  }) : super(
         CastListRoute.name,
         args: CastListRouteArgs(
           key: key,
           showId: showId,
           movieId: movieId,
           episodeId: episodeId,
         ),
         rawQueryParams: {
           'showId': showId,
           'movieId': movieId,
           'episodeId': episodeId,
         },
         initialChildren: children,
       );

  static const String name = 'CastListRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final queryParams = data.queryParams;
      final args = data.argsAs<CastListRouteArgs>(
        orElse: () => CastListRouteArgs(
          showId: queryParams.optString('showId'),
          movieId: queryParams.optString('movieId'),
          episodeId: queryParams.optString('episodeId'),
        ),
      );
      return _i10.CastListPage(
        key: args.key,
        serverName: pathParams.getString('serverName'),
        showId: args.showId,
        movieId: args.movieId,
        episodeId: args.episodeId,
      );
    },
  );
}

class CastListRouteArgs {
  const CastListRouteArgs({
    this.key,
    this.showId,
    this.movieId,
    this.episodeId,
  });

  final _i51.Key? key;

  final String? showId;

  final String? movieId;

  final String? episodeId;

  @override
  String toString() {
    return 'CastListRouteArgs{key: $key, showId: $showId, movieId: $movieId, episodeId: $episodeId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CastListRouteArgs) return false;
    return key == other.key &&
        showId == other.showId &&
        movieId == other.movieId &&
        episodeId == other.episodeId;
  }

  @override
  int get hashCode =>
      key.hashCode ^ showId.hashCode ^ movieId.hashCode ^ episodeId.hashCode;
}

/// generated route for
/// [_i11.ComicReaderPage]
class ComicReaderRoute extends _i50.PageRouteInfo<ComicReaderRouteArgs> {
  ComicReaderRoute({
    _i52.Key? key,
    required String bookId,
    required String mediaFileId,
    String? nodeUrl,
    String? title,
    String? seriesId,
    int? page,
    bool publishPresence = true,
    _i63.ActivityPresenceService? presence,
    List<_i50.PageRouteInfo>? children,
  }) : super(
         ComicReaderRoute.name,
         args: ComicReaderRouteArgs(
           key: key,
           bookId: bookId,
           mediaFileId: mediaFileId,
           nodeUrl: nodeUrl,
           title: title,
           seriesId: seriesId,
           page: page,
           publishPresence: publishPresence,
           presence: presence,
         ),
         rawPathParams: {'bookId': bookId, 'mediaFileId': mediaFileId},
         rawQueryParams: {
           'nodeUrl': nodeUrl,
           'title': title,
           'seriesId': seriesId,
           'page': page,
         },
         initialChildren: children,
       );

  static const String name = 'ComicReaderRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final queryParams = data.queryParams;
      final args = data.argsAs<ComicReaderRouteArgs>(
        orElse: () => ComicReaderRouteArgs(
          bookId: pathParams.getString('bookId'),
          mediaFileId: pathParams.getString('mediaFileId'),
          nodeUrl: queryParams.optString('nodeUrl'),
          title: queryParams.optString('title'),
          seriesId: queryParams.optString('seriesId'),
          page: queryParams.optInt('page'),
        ),
      );
      return _i11.ComicReaderPage(
        key: args.key,
        serverName: pathParams.getString('serverName'),
        bookId: args.bookId,
        mediaFileId: args.mediaFileId,
        nodeUrl: args.nodeUrl,
        title: args.title,
        seriesId: args.seriesId,
        page: args.page,
        publishPresence: args.publishPresence,
        presence: args.presence,
      );
    },
  );
}

class ComicReaderRouteArgs {
  const ComicReaderRouteArgs({
    this.key,
    required this.bookId,
    required this.mediaFileId,
    this.nodeUrl,
    this.title,
    this.seriesId,
    this.page,
    this.publishPresence = true,
    this.presence,
  });

  final _i52.Key? key;

  final String bookId;

  final String mediaFileId;

  final String? nodeUrl;

  final String? title;

  final String? seriesId;

  final int? page;

  final bool publishPresence;

  final _i63.ActivityPresenceService? presence;

  @override
  String toString() {
    return 'ComicReaderRouteArgs{key: $key, bookId: $bookId, mediaFileId: $mediaFileId, nodeUrl: $nodeUrl, title: $title, seriesId: $seriesId, page: $page, publishPresence: $publishPresence, presence: $presence}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ComicReaderRouteArgs) return false;
    return key == other.key &&
        bookId == other.bookId &&
        mediaFileId == other.mediaFileId &&
        nodeUrl == other.nodeUrl &&
        title == other.title &&
        seriesId == other.seriesId &&
        page == other.page &&
        publishPresence == other.publishPresence &&
        presence == other.presence;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      bookId.hashCode ^
      mediaFileId.hashCode ^
      nodeUrl.hashCode ^
      title.hashCode ^
      seriesId.hashCode ^
      page.hashCode ^
      publishPresence.hashCode ^
      presence.hashCode;
}

/// generated route for
/// [_i12.DownloadSettingsPage]
class DownloadSettingsRoute
    extends _i50.PageRouteInfo<DownloadSettingsRouteArgs> {
  DownloadSettingsRoute({
    _i51.Key? key,
    required String serverName,
    bool inShell = false,
    List<_i50.PageRouteInfo>? children,
  }) : super(
         DownloadSettingsRoute.name,
         args: DownloadSettingsRouteArgs(
           key: key,
           serverName: serverName,
           inShell: inShell,
         ),
         rawPathParams: {'serverName': serverName},
         initialChildren: children,
       );

  static const String name = 'DownloadSettingsRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<DownloadSettingsRouteArgs>(
        orElse: () => DownloadSettingsRouteArgs(
          serverName: pathParams.getString('serverName'),
        ),
      );
      return _i12.DownloadSettingsPage(
        key: args.key,
        serverName: args.serverName,
        inShell: args.inShell,
      );
    },
  );
}

class DownloadSettingsRouteArgs {
  const DownloadSettingsRouteArgs({
    this.key,
    required this.serverName,
    this.inShell = false,
  });

  final _i51.Key? key;

  final String serverName;

  final bool inShell;

  @override
  String toString() {
    return 'DownloadSettingsRouteArgs{key: $key, serverName: $serverName, inShell: $inShell}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! DownloadSettingsRouteArgs) return false;
    return key == other.key &&
        serverName == other.serverName &&
        inShell == other.inShell;
  }

  @override
  int get hashCode => key.hashCode ^ serverName.hashCode ^ inShell.hashCode;
}

/// generated route for
/// [_i13.DownloadsPage]
class DownloadsRoute extends _i50.PageRouteInfo<DownloadsRouteArgs> {
  DownloadsRoute({
    _i51.Key? key,
    required String serverName,
    bool inShell = false,
    List<_i50.PageRouteInfo>? children,
  }) : super(
         DownloadsRoute.name,
         args: DownloadsRouteArgs(
           key: key,
           serverName: serverName,
           inShell: inShell,
         ),
         rawPathParams: {'serverName': serverName},
         initialChildren: children,
       );

  static const String name = 'DownloadsRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<DownloadsRouteArgs>(
        orElse: () =>
            DownloadsRouteArgs(serverName: pathParams.getString('serverName')),
      );
      return _i13.DownloadsPage(
        key: args.key,
        serverName: args.serverName,
        inShell: args.inShell,
      );
    },
  );
}

class DownloadsRouteArgs {
  const DownloadsRouteArgs({
    this.key,
    required this.serverName,
    this.inShell = false,
  });

  final _i51.Key? key;

  final String serverName;

  final bool inShell;

  @override
  String toString() {
    return 'DownloadsRouteArgs{key: $key, serverName: $serverName, inShell: $inShell}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! DownloadsRouteArgs) return false;
    return key == other.key &&
        serverName == other.serverName &&
        inShell == other.inShell;
  }

  @override
  int get hashCode => key.hashCode ^ serverName.hashCode ^ inShell.hashCode;
}

/// generated route for
/// [_i14.GamePage]
class GameRoute extends _i50.PageRouteInfo<GameRouteArgs> {
  GameRoute({
    _i51.Key? key,
    required String gameId,
    List<_i50.PageRouteInfo>? children,
  }) : super(
         GameRoute.name,
         args: GameRouteArgs(key: key, gameId: gameId),
         rawPathParams: {'gameId': gameId},
         initialChildren: children,
       );

  static const String name = 'GameRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<GameRouteArgs>(
        orElse: () => GameRouteArgs(gameId: pathParams.getString('gameId')),
      );
      return _i14.GamePage(
        key: args.key,
        serverName: pathParams.getString('serverName'),
        gameId: args.gameId,
      );
    },
  );
}

class GameRouteArgs {
  const GameRouteArgs({this.key, required this.gameId});

  final _i51.Key? key;

  final String gameId;

  @override
  String toString() {
    return 'GameRouteArgs{key: $key, gameId: $gameId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! GameRouteArgs) return false;
    return key == other.key && gameId == other.gameId;
  }

  @override
  int get hashCode => key.hashCode ^ gameId.hashCode;
}

/// generated route for
/// [_i15.GameSettingsPage]
class GameSettingsRoute extends _i50.PageRouteInfo<GameSettingsRouteArgs> {
  GameSettingsRoute({
    _i51.Key? key,
    _i54.Future<List<_i64.SteamLibrary>> Function()? steamLibraries,
    _i54.Future<String?> Function()? pickDirectory,
    List<_i50.PageRouteInfo>? children,
  }) : super(
         GameSettingsRoute.name,
         args: GameSettingsRouteArgs(
           key: key,
           steamLibraries: steamLibraries,
           pickDirectory: pickDirectory,
         ),
         initialChildren: children,
       );

  static const String name = 'GameSettingsRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<GameSettingsRouteArgs>(
        orElse: () => GameSettingsRouteArgs(),
      );
      return _i15.GameSettingsPage(
        key: args.key,
        serverName: pathParams.getString('serverName'),
        steamLibraries: args.steamLibraries,
        pickDirectory: args.pickDirectory,
      );
    },
  );
}

class GameSettingsRouteArgs {
  const GameSettingsRouteArgs({
    this.key,
    this.steamLibraries,
    this.pickDirectory,
  });

  final _i51.Key? key;

  final _i54.Future<List<_i64.SteamLibrary>> Function()? steamLibraries;

  final _i54.Future<String?> Function()? pickDirectory;

  @override
  String toString() {
    return 'GameSettingsRouteArgs{key: $key, steamLibraries: $steamLibraries, pickDirectory: $pickDirectory}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! GameSettingsRouteArgs) return false;
    return key == other.key;
  }

  @override
  int get hashCode => key.hashCode;
}

/// generated route for
/// [_i16.GameUploadCandidatesPage]
class GameUploadCandidatesRoute
    extends _i50.PageRouteInfo<GameUploadCandidatesRouteArgs> {
  GameUploadCandidatesRoute({
    _i51.Key? key,
    required _i58.UploadDirectory directory,
    required List<_i56.GamePlatformOption> platforms,
    _i65.Enum$GamePlatform? platform,
    _i16.GameCandidateScan? scan,
    _i59.GameLibraryIndexLoader? indexLoader,
    _i54.Future<_i55.UploadSourceFolder?> Function()? pickFolder,
    List<_i50.PageRouteInfo>? children,
  }) : super(
         GameUploadCandidatesRoute.name,
         args: GameUploadCandidatesRouteArgs(
           key: key,
           directory: directory,
           platforms: platforms,
           platform: platform,
           scan: scan,
           indexLoader: indexLoader,
           pickFolder: pickFolder,
         ),
         initialChildren: children,
       );

  static const String name = 'GameUploadCandidatesRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<GameUploadCandidatesRouteArgs>();
      return _i16.GameUploadCandidatesPage(
        key: args.key,
        serverName: pathParams.getString('serverName'),
        directory: args.directory,
        platforms: args.platforms,
        platform: args.platform,
        scan: args.scan,
        indexLoader: args.indexLoader,
        pickFolder: args.pickFolder,
      );
    },
  );
}

class GameUploadCandidatesRouteArgs {
  const GameUploadCandidatesRouteArgs({
    this.key,
    required this.directory,
    required this.platforms,
    this.platform,
    this.scan,
    this.indexLoader,
    this.pickFolder,
  });

  final _i51.Key? key;

  final _i58.UploadDirectory directory;

  final List<_i56.GamePlatformOption> platforms;

  final _i65.Enum$GamePlatform? platform;

  final _i16.GameCandidateScan? scan;

  final _i59.GameLibraryIndexLoader? indexLoader;

  final _i54.Future<_i55.UploadSourceFolder?> Function()? pickFolder;

  @override
  String toString() {
    return 'GameUploadCandidatesRouteArgs{key: $key, directory: $directory, platforms: $platforms, platform: $platform, scan: $scan, indexLoader: $indexLoader, pickFolder: $pickFolder}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! GameUploadCandidatesRouteArgs) return false;
    return key == other.key &&
        directory == other.directory &&
        const _i66.ListEquality<_i56.GamePlatformOption>().equals(
          platforms,
          other.platforms,
        ) &&
        platform == other.platform &&
        scan == other.scan &&
        indexLoader == other.indexLoader;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      directory.hashCode ^
      const _i66.ListEquality<_i56.GamePlatformOption>().hash(platforms) ^
      platform.hashCode ^
      scan.hashCode ^
      indexLoader.hashCode;
}

/// generated route for
/// [_i17.HomePage]
class HomeRoute extends _i50.PageRouteInfo<void> {
  const HomeRoute({List<_i50.PageRouteInfo>? children})
    : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      return const _i17.HomePage();
    },
  );
}

/// generated route for
/// [_i18.LocalVideoPage]
class LocalVideoRoute extends _i50.PageRouteInfo<LocalVideoRouteArgs> {
  LocalVideoRoute({
    _i51.Key? key,
    required String serverName,
    List<_i50.PageRouteInfo>? children,
  }) : super(
         LocalVideoRoute.name,
         args: LocalVideoRouteArgs(key: key, serverName: serverName),
         rawPathParams: {'serverName': serverName},
         initialChildren: children,
       );

  static const String name = 'LocalVideoRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<LocalVideoRouteArgs>(
        orElse: () =>
            LocalVideoRouteArgs(serverName: pathParams.getString('serverName')),
      );
      return _i18.LocalVideoPage(key: args.key, serverName: args.serverName);
    },
  );
}

class LocalVideoRouteArgs {
  const LocalVideoRouteArgs({this.key, required this.serverName});

  final _i51.Key? key;

  final String serverName;

  @override
  String toString() {
    return 'LocalVideoRouteArgs{key: $key, serverName: $serverName}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! LocalVideoRouteArgs) return false;
    return key == other.key && serverName == other.serverName;
  }

  @override
  int get hashCode => key.hashCode ^ serverName.hashCode;
}

/// generated route for
/// [_i19.MediaListPage]
class MediaListRoute extends _i50.PageRouteInfo<MediaListRouteArgs> {
  MediaListRoute({
    _i51.Key? key,
    String? kindName,
    String? libraryId,
    String? libraryTypeName,
    List<_i50.PageRouteInfo>? children,
  }) : super(
         MediaListRoute.name,
         args: MediaListRouteArgs(
           key: key,
           kindName: kindName,
           libraryId: libraryId,
           libraryTypeName: libraryTypeName,
         ),
         rawQueryParams: {
           'kind': kindName,
           'libraryId': libraryId,
           'libraryType': libraryTypeName,
         },
         initialChildren: children,
       );

  static const String name = 'MediaListRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final queryParams = data.queryParams;
      final args = data.argsAs<MediaListRouteArgs>(
        orElse: () => MediaListRouteArgs(
          kindName: queryParams.optString('kind'),
          libraryId: queryParams.optString('libraryId'),
          libraryTypeName: queryParams.optString('libraryType'),
        ),
      );
      return _i19.MediaListPage(
        key: args.key,
        serverName: pathParams.getString('serverName'),
        kindName: args.kindName,
        libraryId: args.libraryId,
        libraryTypeName: args.libraryTypeName,
      );
    },
  );
}

class MediaListRouteArgs {
  const MediaListRouteArgs({
    this.key,
    this.kindName,
    this.libraryId,
    this.libraryTypeName,
  });

  final _i51.Key? key;

  final String? kindName;

  final String? libraryId;

  final String? libraryTypeName;

  @override
  String toString() {
    return 'MediaListRouteArgs{key: $key, kindName: $kindName, libraryId: $libraryId, libraryTypeName: $libraryTypeName}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! MediaListRouteArgs) return false;
    return key == other.key &&
        kindName == other.kindName &&
        libraryId == other.libraryId &&
        libraryTypeName == other.libraryTypeName;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      kindName.hashCode ^
      libraryId.hashCode ^
      libraryTypeName.hashCode;
}

/// generated route for
/// [_i20.MoviePage]
class MovieRoute extends _i50.PageRouteInfo<MovieRouteArgs> {
  MovieRoute({
    _i51.Key? key,
    required String movieId,
    String? playQueueId,
    List<_i50.PageRouteInfo>? children,
  }) : super(
         MovieRoute.name,
         args: MovieRouteArgs(
           key: key,
           movieId: movieId,
           playQueueId: playQueueId,
         ),
         rawPathParams: {'movieId': movieId},
         rawQueryParams: {'playQueueId': playQueueId},
         initialChildren: children,
       );

  static const String name = 'MovieRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final queryParams = data.queryParams;
      final args = data.argsAs<MovieRouteArgs>(
        orElse: () => MovieRouteArgs(
          movieId: pathParams.getString('movieId'),
          playQueueId: queryParams.optString('playQueueId'),
        ),
      );
      return _i20.MoviePage(
        key: args.key,
        serverName: pathParams.getString('serverName'),
        movieId: args.movieId,
        playQueueId: args.playQueueId,
      );
    },
  );
}

class MovieRouteArgs {
  const MovieRouteArgs({this.key, required this.movieId, this.playQueueId});

  final _i51.Key? key;

  final String movieId;

  final String? playQueueId;

  @override
  String toString() {
    return 'MovieRouteArgs{key: $key, movieId: $movieId, playQueueId: $playQueueId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! MovieRouteArgs) return false;
    return key == other.key &&
        movieId == other.movieId &&
        playQueueId == other.playQueueId;
  }

  @override
  int get hashCode => key.hashCode ^ movieId.hashCode ^ playQueueId.hashCode;
}

/// generated route for
/// [_i21.MusicPlayerPage]
class MusicPlayerRoute extends _i50.PageRouteInfo<void> {
  const MusicPlayerRoute({List<_i50.PageRouteInfo>? children})
    : super(MusicPlayerRoute.name, initialChildren: children);

  static const String name = 'MusicPlayerRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      return const _i21.MusicPlayerPage();
    },
  );
}

/// generated route for
/// [_i22.OfflineComicReaderPage]
class OfflineComicReaderRoute
    extends _i50.PageRouteInfo<OfflineComicReaderRouteArgs> {
  OfflineComicReaderRoute({
    _i51.Key? key,
    required String serverName,
    required String bookId,
    required String mediaFileId,
    String? nodeUrl,
    String? title,
    List<_i50.PageRouteInfo>? children,
  }) : super(
         OfflineComicReaderRoute.name,
         args: OfflineComicReaderRouteArgs(
           key: key,
           serverName: serverName,
           bookId: bookId,
           mediaFileId: mediaFileId,
           nodeUrl: nodeUrl,
           title: title,
         ),
         rawPathParams: {
           'serverName': serverName,
           'bookId': bookId,
           'mediaFileId': mediaFileId,
         },
         rawQueryParams: {'nodeUrl': nodeUrl, 'title': title},
         initialChildren: children,
       );

  static const String name = 'OfflineComicReaderRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final queryParams = data.queryParams;
      final args = data.argsAs<OfflineComicReaderRouteArgs>(
        orElse: () => OfflineComicReaderRouteArgs(
          serverName: pathParams.getString('serverName'),
          bookId: pathParams.getString('bookId'),
          mediaFileId: pathParams.getString('mediaFileId'),
          nodeUrl: queryParams.optString('nodeUrl'),
          title: queryParams.optString('title'),
        ),
      );
      return _i22.OfflineComicReaderPage(
        key: args.key,
        serverName: args.serverName,
        bookId: args.bookId,
        mediaFileId: args.mediaFileId,
        nodeUrl: args.nodeUrl,
        title: args.title,
      );
    },
  );
}

class OfflineComicReaderRouteArgs {
  const OfflineComicReaderRouteArgs({
    this.key,
    required this.serverName,
    required this.bookId,
    required this.mediaFileId,
    this.nodeUrl,
    this.title,
  });

  final _i51.Key? key;

  final String serverName;

  final String bookId;

  final String mediaFileId;

  final String? nodeUrl;

  final String? title;

  @override
  String toString() {
    return 'OfflineComicReaderRouteArgs{key: $key, serverName: $serverName, bookId: $bookId, mediaFileId: $mediaFileId, nodeUrl: $nodeUrl, title: $title}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! OfflineComicReaderRouteArgs) return false;
    return key == other.key &&
        serverName == other.serverName &&
        bookId == other.bookId &&
        mediaFileId == other.mediaFileId &&
        nodeUrl == other.nodeUrl &&
        title == other.title;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      serverName.hashCode ^
      bookId.hashCode ^
      mediaFileId.hashCode ^
      nodeUrl.hashCode ^
      title.hashCode;
}

/// generated route for
/// [_i22.OfflineReaderPage]
class OfflineReaderRoute extends _i50.PageRouteInfo<OfflineReaderRouteArgs> {
  OfflineReaderRoute({
    _i51.Key? key,
    required String serverName,
    required String bookId,
    required String mediaFileId,
    String? nodeUrl,
    String? title,
    List<_i50.PageRouteInfo>? children,
  }) : super(
         OfflineReaderRoute.name,
         args: OfflineReaderRouteArgs(
           key: key,
           serverName: serverName,
           bookId: bookId,
           mediaFileId: mediaFileId,
           nodeUrl: nodeUrl,
           title: title,
         ),
         rawPathParams: {
           'serverName': serverName,
           'bookId': bookId,
           'mediaFileId': mediaFileId,
         },
         rawQueryParams: {'nodeUrl': nodeUrl, 'title': title},
         initialChildren: children,
       );

  static const String name = 'OfflineReaderRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final queryParams = data.queryParams;
      final args = data.argsAs<OfflineReaderRouteArgs>(
        orElse: () => OfflineReaderRouteArgs(
          serverName: pathParams.getString('serverName'),
          bookId: pathParams.getString('bookId'),
          mediaFileId: pathParams.getString('mediaFileId'),
          nodeUrl: queryParams.optString('nodeUrl'),
          title: queryParams.optString('title'),
        ),
      );
      return _i22.OfflineReaderPage(
        key: args.key,
        serverName: args.serverName,
        bookId: args.bookId,
        mediaFileId: args.mediaFileId,
        nodeUrl: args.nodeUrl,
        title: args.title,
      );
    },
  );
}

class OfflineReaderRouteArgs {
  const OfflineReaderRouteArgs({
    this.key,
    required this.serverName,
    required this.bookId,
    required this.mediaFileId,
    this.nodeUrl,
    this.title,
  });

  final _i51.Key? key;

  final String serverName;

  final String bookId;

  final String mediaFileId;

  final String? nodeUrl;

  final String? title;

  @override
  String toString() {
    return 'OfflineReaderRouteArgs{key: $key, serverName: $serverName, bookId: $bookId, mediaFileId: $mediaFileId, nodeUrl: $nodeUrl, title: $title}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! OfflineReaderRouteArgs) return false;
    return key == other.key &&
        serverName == other.serverName &&
        bookId == other.bookId &&
        mediaFileId == other.mediaFileId &&
        nodeUrl == other.nodeUrl &&
        title == other.title;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      serverName.hashCode ^
      bookId.hashCode ^
      mediaFileId.hashCode ^
      nodeUrl.hashCode ^
      title.hashCode;
}

/// generated route for
/// [_i23.PersonPage]
class PersonRoute extends _i50.PageRouteInfo<PersonRouteArgs> {
  PersonRoute({
    _i51.Key? key,
    required String personId,
    List<_i50.PageRouteInfo>? children,
  }) : super(
         PersonRoute.name,
         args: PersonRouteArgs(key: key, personId: personId),
         rawPathParams: {'personId': personId},
         initialChildren: children,
       );

  static const String name = 'PersonRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<PersonRouteArgs>(
        orElse: () =>
            PersonRouteArgs(personId: pathParams.getString('personId')),
      );
      return _i23.PersonPage(
        key: args.key,
        serverName: pathParams.getString('serverName'),
        personId: args.personId,
      );
    },
  );
}

class PersonRouteArgs {
  const PersonRouteArgs({this.key, required this.personId});

  final _i51.Key? key;

  final String personId;

  @override
  String toString() {
    return 'PersonRouteArgs{key: $key, personId: $personId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PersonRouteArgs) return false;
    return key == other.key && personId == other.personId;
  }

  @override
  int get hashCode => key.hashCode ^ personId.hashCode;
}

/// generated route for
/// [_i24.PlaylistListPage]
class PlaylistListRoute extends _i50.PageRouteInfo<PlaylistListRouteArgs> {
  PlaylistListRoute({
    _i51.Key? key,
    String? libraryId,
    String? libraryTypeName,
    List<_i50.PageRouteInfo>? children,
  }) : super(
         PlaylistListRoute.name,
         args: PlaylistListRouteArgs(
           key: key,
           libraryId: libraryId,
           libraryTypeName: libraryTypeName,
         ),
         rawQueryParams: {
           'libraryId': libraryId,
           'libraryType': libraryTypeName,
         },
         initialChildren: children,
       );

  static const String name = 'PlaylistListRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final queryParams = data.queryParams;
      final args = data.argsAs<PlaylistListRouteArgs>(
        orElse: () => PlaylistListRouteArgs(
          libraryId: queryParams.optString('libraryId'),
          libraryTypeName: queryParams.optString('libraryType'),
        ),
      );
      return _i24.PlaylistListPage(
        key: args.key,
        serverName: pathParams.getString('serverName'),
        libraryId: args.libraryId,
        libraryTypeName: args.libraryTypeName,
      );
    },
  );
}

class PlaylistListRouteArgs {
  const PlaylistListRouteArgs({this.key, this.libraryId, this.libraryTypeName});

  final _i51.Key? key;

  final String? libraryId;

  final String? libraryTypeName;

  @override
  String toString() {
    return 'PlaylistListRouteArgs{key: $key, libraryId: $libraryId, libraryTypeName: $libraryTypeName}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PlaylistListRouteArgs) return false;
    return key == other.key &&
        libraryId == other.libraryId &&
        libraryTypeName == other.libraryTypeName;
  }

  @override
  int get hashCode =>
      key.hashCode ^ libraryId.hashCode ^ libraryTypeName.hashCode;
}

/// generated route for
/// [_i25.PlaylistPage]
class PlaylistRoute extends _i50.PageRouteInfo<PlaylistRouteArgs> {
  PlaylistRoute({
    _i51.Key? key,
    required String playlistId,
    List<_i50.PageRouteInfo>? children,
  }) : super(
         PlaylistRoute.name,
         args: PlaylistRouteArgs(key: key, playlistId: playlistId),
         rawPathParams: {'playlistId': playlistId},
         initialChildren: children,
       );

  static const String name = 'PlaylistRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<PlaylistRouteArgs>(
        orElse: () =>
            PlaylistRouteArgs(playlistId: pathParams.getString('playlistId')),
      );
      return _i25.PlaylistPage(
        key: args.key,
        serverName: pathParams.getString('serverName'),
        playlistId: args.playlistId,
      );
    },
  );
}

class PlaylistRouteArgs {
  const PlaylistRouteArgs({this.key, required this.playlistId});

  final _i51.Key? key;

  final String playlistId;

  @override
  String toString() {
    return 'PlaylistRouteArgs{key: $key, playlistId: $playlistId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PlaylistRouteArgs) return false;
    return key == other.key && playlistId == other.playlistId;
  }

  @override
  int get hashCode => key.hashCode ^ playlistId.hashCode;
}

/// generated route for
/// [_i26.PodcastPage]
class PodcastRoute extends _i50.PageRouteInfo<PodcastRouteArgs> {
  PodcastRoute({
    _i51.Key? key,
    required String podcastId,
    String? playQueueId,
    List<_i50.PageRouteInfo>? children,
  }) : super(
         PodcastRoute.name,
         args: PodcastRouteArgs(
           key: key,
           podcastId: podcastId,
           playQueueId: playQueueId,
         ),
         rawPathParams: {'podcastId': podcastId},
         rawQueryParams: {'playQueueId': playQueueId},
         initialChildren: children,
       );

  static const String name = 'PodcastRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final queryParams = data.queryParams;
      final args = data.argsAs<PodcastRouteArgs>(
        orElse: () => PodcastRouteArgs(
          podcastId: pathParams.getString('podcastId'),
          playQueueId: queryParams.optString('playQueueId'),
        ),
      );
      return _i26.PodcastPage(
        key: args.key,
        serverName: pathParams.getString('serverName'),
        podcastId: args.podcastId,
        playQueueId: args.playQueueId,
      );
    },
  );
}

class PodcastRouteArgs {
  const PodcastRouteArgs({this.key, required this.podcastId, this.playQueueId});

  final _i51.Key? key;

  final String podcastId;

  final String? playQueueId;

  @override
  String toString() {
    return 'PodcastRouteArgs{key: $key, podcastId: $podcastId, playQueueId: $playQueueId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PodcastRouteArgs) return false;
    return key == other.key &&
        podcastId == other.podcastId &&
        playQueueId == other.playQueueId;
  }

  @override
  int get hashCode => key.hashCode ^ podcastId.hashCode ^ playQueueId.hashCode;
}

/// generated route for
/// [_i27.ReaderPage]
class ReaderRoute extends _i50.PageRouteInfo<ReaderRouteArgs> {
  ReaderRoute({
    _i52.Key? key,
    required String bookId,
    required String mediaFileId,
    String? nodeUrl,
    String? title,
    int? chapter,
    bool readAloud = false,
    bool publishPresence = true,
    _i63.ActivityPresenceService? presence,
    List<_i50.PageRouteInfo>? children,
  }) : super(
         ReaderRoute.name,
         args: ReaderRouteArgs(
           key: key,
           bookId: bookId,
           mediaFileId: mediaFileId,
           nodeUrl: nodeUrl,
           title: title,
           chapter: chapter,
           readAloud: readAloud,
           publishPresence: publishPresence,
           presence: presence,
         ),
         rawPathParams: {'bookId': bookId, 'mediaFileId': mediaFileId},
         rawQueryParams: {
           'nodeUrl': nodeUrl,
           'title': title,
           'chapter': chapter,
           'readAloud': readAloud,
         },
         initialChildren: children,
       );

  static const String name = 'ReaderRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final queryParams = data.queryParams;
      final args = data.argsAs<ReaderRouteArgs>(
        orElse: () => ReaderRouteArgs(
          bookId: pathParams.getString('bookId'),
          mediaFileId: pathParams.getString('mediaFileId'),
          nodeUrl: queryParams.optString('nodeUrl'),
          title: queryParams.optString('title'),
          chapter: queryParams.optInt('chapter'),
          readAloud: queryParams.getBool('readAloud', false),
        ),
      );
      return _i27.ReaderPage(
        key: args.key,
        serverName: pathParams.getString('serverName'),
        bookId: args.bookId,
        mediaFileId: args.mediaFileId,
        nodeUrl: args.nodeUrl,
        title: args.title,
        chapter: args.chapter,
        readAloud: args.readAloud,
        publishPresence: args.publishPresence,
        presence: args.presence,
      );
    },
  );
}

class ReaderRouteArgs {
  const ReaderRouteArgs({
    this.key,
    required this.bookId,
    required this.mediaFileId,
    this.nodeUrl,
    this.title,
    this.chapter,
    this.readAloud = false,
    this.publishPresence = true,
    this.presence,
  });

  final _i52.Key? key;

  final String bookId;

  final String mediaFileId;

  final String? nodeUrl;

  final String? title;

  final int? chapter;

  final bool readAloud;

  final bool publishPresence;

  final _i63.ActivityPresenceService? presence;

  @override
  String toString() {
    return 'ReaderRouteArgs{key: $key, bookId: $bookId, mediaFileId: $mediaFileId, nodeUrl: $nodeUrl, title: $title, chapter: $chapter, readAloud: $readAloud, publishPresence: $publishPresence, presence: $presence}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ReaderRouteArgs) return false;
    return key == other.key &&
        bookId == other.bookId &&
        mediaFileId == other.mediaFileId &&
        nodeUrl == other.nodeUrl &&
        title == other.title &&
        chapter == other.chapter &&
        readAloud == other.readAloud &&
        publishPresence == other.publishPresence &&
        presence == other.presence;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      bookId.hashCode ^
      mediaFileId.hashCode ^
      nodeUrl.hashCode ^
      title.hashCode ^
      chapter.hashCode ^
      readAloud.hashCode ^
      publishPresence.hashCode ^
      presence.hashCode;
}

/// generated route for
/// [_i28.RelatedShowsPage]
class RelatedShowsRoute extends _i50.PageRouteInfo<RelatedShowsRouteArgs> {
  RelatedShowsRoute({
    _i51.Key? key,
    String? showId,
    List<_i50.PageRouteInfo>? children,
  }) : super(
         RelatedShowsRoute.name,
         args: RelatedShowsRouteArgs(key: key, showId: showId),
         rawQueryParams: {'showId': showId},
         initialChildren: children,
       );

  static const String name = 'RelatedShowsRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final queryParams = data.queryParams;
      final args = data.argsAs<RelatedShowsRouteArgs>(
        orElse: () =>
            RelatedShowsRouteArgs(showId: queryParams.optString('showId')),
      );
      return _i28.RelatedShowsPage(
        key: args.key,
        serverName: pathParams.getString('serverName'),
        showId: args.showId,
      );
    },
  );
}

class RelatedShowsRouteArgs {
  const RelatedShowsRouteArgs({this.key, this.showId});

  final _i51.Key? key;

  final String? showId;

  @override
  String toString() {
    return 'RelatedShowsRouteArgs{key: $key, showId: $showId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! RelatedShowsRouteArgs) return false;
    return key == other.key && showId == other.showId;
  }

  @override
  int get hashCode => key.hashCode ^ showId.hashCode;
}

/// generated route for
/// [_i29.RemoteControlPage]
class RemoteControlRoute extends _i50.PageRouteInfo<RemoteControlRouteArgs> {
  RemoteControlRoute({
    _i51.Key? key,
    required String serverName,
    required String playQueueId,
    List<_i50.PageRouteInfo>? children,
  }) : super(
         RemoteControlRoute.name,
         args: RemoteControlRouteArgs(
           key: key,
           serverName: serverName,
           playQueueId: playQueueId,
         ),
         rawPathParams: {'serverName': serverName, 'playQueueId': playQueueId},
         initialChildren: children,
       );

  static const String name = 'RemoteControlRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<RemoteControlRouteArgs>(
        orElse: () => RemoteControlRouteArgs(
          serverName: pathParams.getString('serverName'),
          playQueueId: pathParams.getString('playQueueId'),
        ),
      );
      return _i29.RemoteControlPage(
        key: args.key,
        serverName: args.serverName,
        playQueueId: args.playQueueId,
      );
    },
  );
}

class RemoteControlRouteArgs {
  const RemoteControlRouteArgs({
    this.key,
    required this.serverName,
    required this.playQueueId,
  });

  final _i51.Key? key;

  final String serverName;

  final String playQueueId;

  @override
  String toString() {
    return 'RemoteControlRouteArgs{key: $key, serverName: $serverName, playQueueId: $playQueueId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! RemoteControlRouteArgs) return false;
    return key == other.key &&
        serverName == other.serverName &&
        playQueueId == other.playQueueId;
  }

  @override
  int get hashCode => key.hashCode ^ serverName.hashCode ^ playQueueId.hashCode;
}

/// generated route for
/// [_i30.SearchPage]
class SearchRoute extends _i50.PageRouteInfo<SearchRouteArgs> {
  SearchRoute({
    _i51.Key? key,
    String? libraryId,
    String? query,
    List<_i50.PageRouteInfo>? children,
  }) : super(
         SearchRoute.name,
         args: SearchRouteArgs(key: key, libraryId: libraryId, query: query),
         rawQueryParams: {'libraryId': libraryId, 'q': query},
         initialChildren: children,
       );

  static const String name = 'SearchRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final queryParams = data.queryParams;
      final args = data.argsAs<SearchRouteArgs>(
        orElse: () => SearchRouteArgs(
          libraryId: queryParams.optString('libraryId'),
          query: queryParams.optString('q'),
        ),
      );
      return _i30.SearchPage(
        key: args.key,
        serverName: pathParams.getString('serverName'),
        libraryId: args.libraryId,
        query: args.query,
      );
    },
  );
}

class SearchRouteArgs {
  const SearchRouteArgs({this.key, this.libraryId, this.query});

  final _i51.Key? key;

  final String? libraryId;

  final String? query;

  @override
  String toString() {
    return 'SearchRouteArgs{key: $key, libraryId: $libraryId, query: $query}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SearchRouteArgs) return false;
    return key == other.key &&
        libraryId == other.libraryId &&
        query == other.query;
  }

  @override
  int get hashCode => key.hashCode ^ libraryId.hashCode ^ query.hashCode;
}

/// generated route for
/// [_i31.SeriesPage]
class SeriesRoute extends _i50.PageRouteInfo<SeriesRouteArgs> {
  SeriesRoute({
    _i51.Key? key,
    required String seriesId,
    List<_i50.PageRouteInfo>? children,
  }) : super(
         SeriesRoute.name,
         args: SeriesRouteArgs(key: key, seriesId: seriesId),
         rawPathParams: {'seriesId': seriesId},
         initialChildren: children,
       );

  static const String name = 'SeriesRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<SeriesRouteArgs>(
        orElse: () =>
            SeriesRouteArgs(seriesId: pathParams.getString('seriesId')),
      );
      return _i31.SeriesPage(
        key: args.key,
        serverName: pathParams.getString('serverName'),
        seriesId: args.seriesId,
      );
    },
  );
}

class SeriesRouteArgs {
  const SeriesRouteArgs({this.key, required this.seriesId});

  final _i51.Key? key;

  final String seriesId;

  @override
  String toString() {
    return 'SeriesRouteArgs{key: $key, seriesId: $seriesId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SeriesRouteArgs) return false;
    return key == other.key && seriesId == other.seriesId;
  }

  @override
  int get hashCode => key.hashCode ^ seriesId.hashCode;
}

/// generated route for
/// [_i32.ServerDownloadSettingsPage]
class ServerDownloadSettingsRoute
    extends _i50.PageRouteInfo<ServerDownloadSettingsRouteArgs> {
  ServerDownloadSettingsRoute({
    _i51.Key? key,
    List<_i50.PageRouteInfo>? children,
  }) : super(
         ServerDownloadSettingsRoute.name,
         args: ServerDownloadSettingsRouteArgs(key: key),
         initialChildren: children,
       );

  static const String name = 'ServerDownloadSettingsRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<ServerDownloadSettingsRouteArgs>(
        orElse: () => ServerDownloadSettingsRouteArgs(),
      );
      return _i32.ServerDownloadSettingsPage(
        key: args.key,
        serverName: pathParams.getString('serverName'),
      );
    },
  );
}

class ServerDownloadSettingsRouteArgs {
  const ServerDownloadSettingsRouteArgs({this.key});

  final _i51.Key? key;

  @override
  String toString() {
    return 'ServerDownloadSettingsRouteArgs{key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ServerDownloadSettingsRouteArgs) return false;
    return key == other.key;
  }

  @override
  int get hashCode => key.hashCode;
}

/// generated route for
/// [_i32.ServerDownloadsPage]
class ServerDownloadsRoute
    extends _i50.PageRouteInfo<ServerDownloadsRouteArgs> {
  ServerDownloadsRoute({_i51.Key? key, List<_i50.PageRouteInfo>? children})
    : super(
        ServerDownloadsRoute.name,
        args: ServerDownloadsRouteArgs(key: key),
        initialChildren: children,
      );

  static const String name = 'ServerDownloadsRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<ServerDownloadsRouteArgs>(
        orElse: () => ServerDownloadsRouteArgs(),
      );
      return _i32.ServerDownloadsPage(
        key: args.key,
        serverName: pathParams.getString('serverName'),
      );
    },
  );
}

class ServerDownloadsRouteArgs {
  const ServerDownloadsRouteArgs({this.key});

  final _i51.Key? key;

  @override
  String toString() {
    return 'ServerDownloadsRouteArgs{key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ServerDownloadsRouteArgs) return false;
    return key == other.key;
  }

  @override
  int get hashCode => key.hashCode;
}

/// generated route for
/// [_i33.ServerHomeContentPage]
class ServerHomeContentRoute
    extends _i50.PageRouteInfo<ServerHomeContentRouteArgs> {
  ServerHomeContentRoute({_i51.Key? key, List<_i50.PageRouteInfo>? children})
    : super(
        ServerHomeContentRoute.name,
        args: ServerHomeContentRouteArgs(key: key),
        initialChildren: children,
      );

  static const String name = 'ServerHomeContentRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<ServerHomeContentRouteArgs>(
        orElse: () => ServerHomeContentRouteArgs(),
      );
      return _i33.ServerHomeContentPage(
        key: args.key,
        serverName: pathParams.getString('serverName'),
      );
    },
  );
}

class ServerHomeContentRouteArgs {
  const ServerHomeContentRouteArgs({this.key});

  final _i51.Key? key;

  @override
  String toString() {
    return 'ServerHomeContentRouteArgs{key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ServerHomeContentRouteArgs) return false;
    return key == other.key;
  }

  @override
  int get hashCode => key.hashCode;
}

/// generated route for
/// [_i34.ServerHomeOverviewPage]
class ServerHomeOverviewRoute
    extends _i50.PageRouteInfo<ServerHomeOverviewRouteArgs> {
  ServerHomeOverviewRoute({_i51.Key? key, List<_i50.PageRouteInfo>? children})
    : super(
        ServerHomeOverviewRoute.name,
        args: ServerHomeOverviewRouteArgs(key: key),
        initialChildren: children,
      );

  static const String name = 'ServerHomeOverviewRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<ServerHomeOverviewRouteArgs>(
        orElse: () => ServerHomeOverviewRouteArgs(),
      );
      return _i34.ServerHomeOverviewPage(
        key: args.key,
        serverName: pathParams.getString('serverName'),
      );
    },
  );
}

class ServerHomeOverviewRouteArgs {
  const ServerHomeOverviewRouteArgs({this.key});

  final _i51.Key? key;

  @override
  String toString() {
    return 'ServerHomeOverviewRouteArgs{key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ServerHomeOverviewRouteArgs) return false;
    return key == other.key;
  }

  @override
  int get hashCode => key.hashCode;
}

/// generated route for
/// [_i35.ServerHomePage]
class ServerHomeRoute extends _i50.PageRouteInfo<ServerHomeRouteArgs> {
  ServerHomeRoute({
    _i51.Key? key,
    required String serverName,
    List<_i50.PageRouteInfo>? children,
  }) : super(
         ServerHomeRoute.name,
         args: ServerHomeRouteArgs(key: key, serverName: serverName),
         rawPathParams: {'serverName': serverName},
         initialChildren: children,
       );

  static const String name = 'ServerHomeRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<ServerHomeRouteArgs>(
        orElse: () =>
            ServerHomeRouteArgs(serverName: pathParams.getString('serverName')),
      );
      return _i35.ServerHomePage(key: args.key, serverName: args.serverName);
    },
  );
}

class ServerHomeRouteArgs {
  const ServerHomeRouteArgs({this.key, required this.serverName});

  final _i51.Key? key;

  final String serverName;

  @override
  String toString() {
    return 'ServerHomeRouteArgs{key: $key, serverName: $serverName}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ServerHomeRouteArgs) return false;
    return key == other.key && serverName == other.serverName;
  }

  @override
  int get hashCode => key.hashCode ^ serverName.hashCode;
}

/// generated route for
/// [_i32.ServerLocalVideoPage]
class ServerLocalVideoRoute
    extends _i50.PageRouteInfo<ServerLocalVideoRouteArgs> {
  ServerLocalVideoRoute({_i51.Key? key, List<_i50.PageRouteInfo>? children})
    : super(
        ServerLocalVideoRoute.name,
        args: ServerLocalVideoRouteArgs(key: key),
        initialChildren: children,
      );

  static const String name = 'ServerLocalVideoRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<ServerLocalVideoRouteArgs>(
        orElse: () => ServerLocalVideoRouteArgs(),
      );
      return _i32.ServerLocalVideoPage(
        key: args.key,
        serverName: pathParams.getString('serverName'),
      );
    },
  );
}

class ServerLocalVideoRouteArgs {
  const ServerLocalVideoRouteArgs({this.key});

  final _i51.Key? key;

  @override
  String toString() {
    return 'ServerLocalVideoRouteArgs{key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ServerLocalVideoRouteArgs) return false;
    return key == other.key;
  }

  @override
  int get hashCode => key.hashCode;
}

/// generated route for
/// [_i36.ServerNodePage]
class ServerNodeRoute extends _i50.PageRouteInfo<ServerNodeRouteArgs> {
  ServerNodeRoute({
    _i51.Key? key,
    required String nodeName,
    List<_i50.PageRouteInfo>? children,
  }) : super(
         ServerNodeRoute.name,
         args: ServerNodeRouteArgs(key: key, nodeName: nodeName),
         rawPathParams: {'nodeName': nodeName},
         initialChildren: children,
       );

  static const String name = 'ServerNodeRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<ServerNodeRouteArgs>(
        orElse: () =>
            ServerNodeRouteArgs(nodeName: pathParams.getString('nodeName')),
      );
      return _i36.ServerNodePage(
        key: args.key,
        serverName: pathParams.getString('serverName'),
        nodeName: args.nodeName,
      );
    },
  );
}

class ServerNodeRouteArgs {
  const ServerNodeRouteArgs({this.key, required this.nodeName});

  final _i51.Key? key;

  final String nodeName;

  @override
  String toString() {
    return 'ServerNodeRouteArgs{key: $key, nodeName: $nodeName}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ServerNodeRouteArgs) return false;
    return key == other.key && nodeName == other.nodeName;
  }

  @override
  int get hashCode => key.hashCode ^ nodeName.hashCode;
}

/// generated route for
/// [_i37.ServerNowPlayingPage]
class ServerNowPlayingRoute
    extends _i50.PageRouteInfo<ServerNowPlayingRouteArgs> {
  ServerNowPlayingRoute({_i51.Key? key, List<_i50.PageRouteInfo>? children})
    : super(
        ServerNowPlayingRoute.name,
        args: ServerNowPlayingRouteArgs(key: key),
        initialChildren: children,
      );

  static const String name = 'ServerNowPlayingRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<ServerNowPlayingRouteArgs>(
        orElse: () => ServerNowPlayingRouteArgs(),
      );
      return _i37.ServerNowPlayingPage(
        key: args.key,
        serverName: pathParams.getString('serverName'),
      );
    },
  );
}

class ServerNowPlayingRouteArgs {
  const ServerNowPlayingRouteArgs({this.key});

  final _i51.Key? key;

  @override
  String toString() {
    return 'ServerNowPlayingRouteArgs{key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ServerNowPlayingRouteArgs) return false;
    return key == other.key;
  }

  @override
  int get hashCode => key.hashCode;
}

/// generated route for
/// [_i38.ServerSettingsAboutPage]
class ServerSettingsAboutRoute
    extends _i50.PageRouteInfo<ServerSettingsAboutRouteArgs> {
  ServerSettingsAboutRoute({_i51.Key? key, List<_i50.PageRouteInfo>? children})
    : super(
        ServerSettingsAboutRoute.name,
        args: ServerSettingsAboutRouteArgs(key: key),
        initialChildren: children,
      );

  static const String name = 'ServerSettingsAboutRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<ServerSettingsAboutRouteArgs>(
        orElse: () => ServerSettingsAboutRouteArgs(),
      );
      return _i38.ServerSettingsAboutPage(
        key: args.key,
        serverName: pathParams.getString('serverName'),
      );
    },
  );
}

class ServerSettingsAboutRouteArgs {
  const ServerSettingsAboutRouteArgs({this.key});

  final _i51.Key? key;

  @override
  String toString() {
    return 'ServerSettingsAboutRouteArgs{key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ServerSettingsAboutRouteArgs) return false;
    return key == other.key;
  }

  @override
  int get hashCode => key.hashCode;
}

/// generated route for
/// [_i39.ServerSettingsClusterPage]
class ServerSettingsClusterRoute
    extends _i50.PageRouteInfo<ServerSettingsClusterRouteArgs> {
  ServerSettingsClusterRoute({
    _i51.Key? key,
    List<_i50.PageRouteInfo>? children,
  }) : super(
         ServerSettingsClusterRoute.name,
         args: ServerSettingsClusterRouteArgs(key: key),
         initialChildren: children,
       );

  static const String name = 'ServerSettingsClusterRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<ServerSettingsClusterRouteArgs>(
        orElse: () => ServerSettingsClusterRouteArgs(),
      );
      return _i39.ServerSettingsClusterPage(
        key: args.key,
        serverName: pathParams.getString('serverName'),
      );
    },
  );
}

class ServerSettingsClusterRouteArgs {
  const ServerSettingsClusterRouteArgs({this.key});

  final _i51.Key? key;

  @override
  String toString() {
    return 'ServerSettingsClusterRouteArgs{key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ServerSettingsClusterRouteArgs) return false;
    return key == other.key;
  }

  @override
  int get hashCode => key.hashCode;
}

/// generated route for
/// [_i40.ServerSettingsDevicesPage]
class ServerSettingsDevicesRoute
    extends _i50.PageRouteInfo<ServerSettingsDevicesRouteArgs> {
  ServerSettingsDevicesRoute({
    _i51.Key? key,
    List<_i50.PageRouteInfo>? children,
  }) : super(
         ServerSettingsDevicesRoute.name,
         args: ServerSettingsDevicesRouteArgs(key: key),
         initialChildren: children,
       );

  static const String name = 'ServerSettingsDevicesRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<ServerSettingsDevicesRouteArgs>(
        orElse: () => ServerSettingsDevicesRouteArgs(),
      );
      return _i40.ServerSettingsDevicesPage(
        key: args.key,
        serverName: pathParams.getString('serverName'),
      );
    },
  );
}

class ServerSettingsDevicesRouteArgs {
  const ServerSettingsDevicesRouteArgs({this.key});

  final _i51.Key? key;

  @override
  String toString() {
    return 'ServerSettingsDevicesRouteArgs{key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ServerSettingsDevicesRouteArgs) return false;
    return key == other.key;
  }

  @override
  int get hashCode => key.hashCode;
}

/// generated route for
/// [_i41.ServerSettingsLanguagePage]
class ServerSettingsLanguageRoute
    extends _i50.PageRouteInfo<ServerSettingsLanguageRouteArgs> {
  ServerSettingsLanguageRoute({
    _i51.Key? key,
    List<_i50.PageRouteInfo>? children,
  }) : super(
         ServerSettingsLanguageRoute.name,
         args: ServerSettingsLanguageRouteArgs(key: key),
         initialChildren: children,
       );

  static const String name = 'ServerSettingsLanguageRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<ServerSettingsLanguageRouteArgs>(
        orElse: () => ServerSettingsLanguageRouteArgs(),
      );
      return _i41.ServerSettingsLanguagePage(
        key: args.key,
        serverName: pathParams.getString('serverName'),
      );
    },
  );
}

class ServerSettingsLanguageRouteArgs {
  const ServerSettingsLanguageRouteArgs({this.key});

  final _i51.Key? key;

  @override
  String toString() {
    return 'ServerSettingsLanguageRouteArgs{key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ServerSettingsLanguageRouteArgs) return false;
    return key == other.key;
  }

  @override
  int get hashCode => key.hashCode;
}

/// generated route for
/// [_i42.ServerSettingsPage]
class ServerSettingsRoute extends _i50.PageRouteInfo<ServerSettingsRouteArgs> {
  ServerSettingsRoute({_i52.Key? key, List<_i50.PageRouteInfo>? children})
    : super(
        ServerSettingsRoute.name,
        args: ServerSettingsRouteArgs(key: key),
        initialChildren: children,
      );

  static const String name = 'ServerSettingsRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<ServerSettingsRouteArgs>(
        orElse: () => ServerSettingsRouteArgs(),
      );
      return _i42.ServerSettingsPage(
        key: args.key,
        serverName: pathParams.getString('serverName'),
      );
    },
  );
}

class ServerSettingsRouteArgs {
  const ServerSettingsRouteArgs({this.key});

  final _i52.Key? key;

  @override
  String toString() {
    return 'ServerSettingsRouteArgs{key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ServerSettingsRouteArgs) return false;
    return key == other.key;
  }

  @override
  int get hashCode => key.hashCode;
}

/// generated route for
/// [_i43.ServerSettingsPlaybackPage]
class ServerSettingsPlaybackRoute
    extends _i50.PageRouteInfo<ServerSettingsPlaybackRouteArgs> {
  ServerSettingsPlaybackRoute({
    _i52.Key? key,
    List<_i50.PageRouteInfo>? children,
  }) : super(
         ServerSettingsPlaybackRoute.name,
         args: ServerSettingsPlaybackRouteArgs(key: key),
         initialChildren: children,
       );

  static const String name = 'ServerSettingsPlaybackRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<ServerSettingsPlaybackRouteArgs>(
        orElse: () => ServerSettingsPlaybackRouteArgs(),
      );
      return _i43.ServerSettingsPlaybackPage(
        key: args.key,
        serverName: pathParams.getString('serverName'),
      );
    },
  );
}

class ServerSettingsPlaybackRouteArgs {
  const ServerSettingsPlaybackRouteArgs({this.key});

  final _i52.Key? key;

  @override
  String toString() {
    return 'ServerSettingsPlaybackRouteArgs{key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ServerSettingsPlaybackRouteArgs) return false;
    return key == other.key;
  }

  @override
  int get hashCode => key.hashCode;
}

/// generated route for
/// [_i44.ServerSettingsSharingPage]
class ServerSettingsSharingRoute
    extends _i50.PageRouteInfo<ServerSettingsSharingRouteArgs> {
  ServerSettingsSharingRoute({
    _i51.Key? key,
    List<_i50.PageRouteInfo>? children,
  }) : super(
         ServerSettingsSharingRoute.name,
         args: ServerSettingsSharingRouteArgs(key: key),
         initialChildren: children,
       );

  static const String name = 'ServerSettingsSharingRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<ServerSettingsSharingRouteArgs>(
        orElse: () => ServerSettingsSharingRouteArgs(),
      );
      return _i44.ServerSettingsSharingPage(
        key: args.key,
        serverName: pathParams.getString('serverName'),
      );
    },
  );
}

class ServerSettingsSharingRouteArgs {
  const ServerSettingsSharingRouteArgs({this.key});

  final _i51.Key? key;

  @override
  String toString() {
    return 'ServerSettingsSharingRouteArgs{key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ServerSettingsSharingRouteArgs) return false;
    return key == other.key;
  }

  @override
  int get hashCode => key.hashCode;
}

/// generated route for
/// [_i45.ShowEpisodePage]
class ShowEpisodeRoute extends _i50.PageRouteInfo<ShowEpisodeRouteArgs> {
  ShowEpisodeRoute({
    _i51.Key? key,
    required String showId,
    required String episodeId,
    String? playQueueId,
    List<_i50.PageRouteInfo>? children,
  }) : super(
         ShowEpisodeRoute.name,
         args: ShowEpisodeRouteArgs(
           key: key,
           showId: showId,
           episodeId: episodeId,
           playQueueId: playQueueId,
         ),
         rawPathParams: {'showId': showId, 'episodeId': episodeId},
         rawQueryParams: {'playQueueId': playQueueId},
         initialChildren: children,
       );

  static const String name = 'ShowEpisodeRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final queryParams = data.queryParams;
      final args = data.argsAs<ShowEpisodeRouteArgs>(
        orElse: () => ShowEpisodeRouteArgs(
          showId: pathParams.getString('showId'),
          episodeId: pathParams.getString('episodeId'),
          playQueueId: queryParams.optString('playQueueId'),
        ),
      );
      return _i45.ShowEpisodePage(
        key: args.key,
        serverName: pathParams.getString('serverName'),
        showId: args.showId,
        episodeId: args.episodeId,
        playQueueId: args.playQueueId,
      );
    },
  );
}

class ShowEpisodeRouteArgs {
  const ShowEpisodeRouteArgs({
    this.key,
    required this.showId,
    required this.episodeId,
    this.playQueueId,
  });

  final _i51.Key? key;

  final String showId;

  final String episodeId;

  final String? playQueueId;

  @override
  String toString() {
    return 'ShowEpisodeRouteArgs{key: $key, showId: $showId, episodeId: $episodeId, playQueueId: $playQueueId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ShowEpisodeRouteArgs) return false;
    return key == other.key &&
        showId == other.showId &&
        episodeId == other.episodeId &&
        playQueueId == other.playQueueId;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      showId.hashCode ^
      episodeId.hashCode ^
      playQueueId.hashCode;
}

/// generated route for
/// [_i46.ShowHomePage]
class ShowHomeRoute extends _i50.PageRouteInfo<ShowHomeRouteArgs> {
  ShowHomeRoute({
    _i51.Key? key,
    String? libraryId,
    String? view,
    String? kind,
    String? layout,
    String? filter,
    List<_i50.PageRouteInfo>? children,
  }) : super(
         ShowHomeRoute.name,
         args: ShowHomeRouteArgs(
           key: key,
           libraryId: libraryId,
           view: view,
           kind: kind,
           layout: layout,
           filter: filter,
         ),
         rawQueryParams: {
           'libraryId': libraryId,
           'view': view,
           'kind': kind,
           'layout': layout,
           'filter': filter,
         },
         initialChildren: children,
       );

  static const String name = 'ShowHomeRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final queryParams = data.queryParams;
      final args = data.argsAs<ShowHomeRouteArgs>(
        orElse: () => ShowHomeRouteArgs(
          libraryId: queryParams.optString('libraryId'),
          view: queryParams.optString('view'),
          kind: queryParams.optString('kind'),
          layout: queryParams.optString('layout'),
          filter: queryParams.optString('filter'),
        ),
      );
      return _i46.ShowHomePage(
        key: args.key,
        serverName: pathParams.getString('serverName'),
        libraryId: args.libraryId,
        view: args.view,
        kind: args.kind,
        layout: args.layout,
        filter: args.filter,
      );
    },
  );
}

class ShowHomeRouteArgs {
  const ShowHomeRouteArgs({
    this.key,
    this.libraryId,
    this.view,
    this.kind,
    this.layout,
    this.filter,
  });

  final _i51.Key? key;

  final String? libraryId;

  final String? view;

  final String? kind;

  final String? layout;

  final String? filter;

  @override
  String toString() {
    return 'ShowHomeRouteArgs{key: $key, libraryId: $libraryId, view: $view, kind: $kind, layout: $layout, filter: $filter}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ShowHomeRouteArgs) return false;
    return key == other.key &&
        libraryId == other.libraryId &&
        view == other.view &&
        kind == other.kind &&
        layout == other.layout &&
        filter == other.filter;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      libraryId.hashCode ^
      view.hashCode ^
      kind.hashCode ^
      layout.hashCode ^
      filter.hashCode;
}

/// generated route for
/// [_i47.ShowOverviewContentPage]
class ShowOverviewContentRoute
    extends _i50.PageRouteInfo<ShowOverviewContentRouteArgs> {
  ShowOverviewContentRoute({
    _i51.Key? key,
    required String showId,
    List<_i50.PageRouteInfo>? children,
  }) : super(
         ShowOverviewContentRoute.name,
         args: ShowOverviewContentRouteArgs(key: key, showId: showId),
         rawPathParams: {'showId': showId},
         initialChildren: children,
       );

  static const String name = 'ShowOverviewContentRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<ShowOverviewContentRouteArgs>(
        orElse: () => ShowOverviewContentRouteArgs(
          showId: pathParams.getString('showId'),
        ),
      );
      return _i47.ShowOverviewContentPage(
        key: args.key,
        serverName: pathParams.getString('serverName'),
        showId: args.showId,
      );
    },
  );
}

class ShowOverviewContentRouteArgs {
  const ShowOverviewContentRouteArgs({this.key, required this.showId});

  final _i51.Key? key;

  final String showId;

  @override
  String toString() {
    return 'ShowOverviewContentRouteArgs{key: $key, showId: $showId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ShowOverviewContentRouteArgs) return false;
    return key == other.key && showId == other.showId;
  }

  @override
  int get hashCode => key.hashCode ^ showId.hashCode;
}

/// generated route for
/// [_i48.ShowOverviewPage]
class ShowOverviewRoute extends _i50.PageRouteInfo<ShowOverviewRouteArgs> {
  ShowOverviewRoute({
    _i51.Key? key,
    required String showId,
    List<_i50.PageRouteInfo>? children,
  }) : super(
         ShowOverviewRoute.name,
         args: ShowOverviewRouteArgs(key: key, showId: showId),
         rawPathParams: {'showId': showId},
         initialChildren: children,
       );

  static const String name = 'ShowOverviewRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<ShowOverviewRouteArgs>(
        orElse: () =>
            ShowOverviewRouteArgs(showId: pathParams.getString('showId')),
      );
      return _i48.ShowOverviewPage(
        key: args.key,
        serverName: pathParams.getString('serverName'),
        showId: args.showId,
      );
    },
  );
}

class ShowOverviewRouteArgs {
  const ShowOverviewRouteArgs({this.key, required this.showId});

  final _i51.Key? key;

  final String showId;

  @override
  String toString() {
    return 'ShowOverviewRouteArgs{key: $key, showId: $showId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ShowOverviewRouteArgs) return false;
    return key == other.key && showId == other.showId;
  }

  @override
  int get hashCode => key.hashCode ^ showId.hashCode;
}

/// generated route for
/// [_i49.SleepTimerSettingsPage]
class SleepTimerSettingsRoute extends _i50.PageRouteInfo<void> {
  const SleepTimerSettingsRoute({List<_i50.PageRouteInfo>? children})
    : super(SleepTimerSettingsRoute.name, initialChildren: children);

  static const String name = 'SleepTimerSettingsRoute';

  static _i50.PageInfo page = _i50.PageInfo(
    name,
    builder: (data) {
      return const _i49.SleepTimerSettingsPage();
    },
  );
}
