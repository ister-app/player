import 'package:player/components/photos/PhotoOfflinePage.dart';
import 'package:player/utils/photos/PhotoOfflineStore.dart';
import 'package:player/utils/LoggerService.dart';
import 'dart:async';
import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:player/components/SettingsSection.dart';
import 'package:player/components/TvFocusable.dart';
import 'package:player/components/download/AutoNextDialog.dart';
import 'package:player/components/download/DownloadMenuItem.dart';
import 'package:player/components/games/GameInstallsSection.dart';
import 'package:player/l10n/app_localizations.dart';
import 'package:player/routes/AppRouter.gr.dart';
import 'package:player/utils/DurationUtil.dart';
import 'package:player/utils/EpisodeParts.dart';
import 'package:player/utils/MediaPlayerHandler.dart';
import 'package:player/utils/download/AutoNextPreferences.dart';
import 'package:player/utils/download/AutoNextService.dart';
import 'package:player/utils/download/DownloadModels.dart';
import 'package:player/utils/download/DownloadService.dart';
import 'package:player/utils/download/DownloadWakelock.dart';
import 'package:player/utils/download/LocalPlayQueue.dart';
import 'package:player/utils/download/OfflineProgressStore.dart';
import 'package:player/utils/download/OfflineSyncService.dart';
import 'package:player/utils/games/GameInstallStore.dart';
import 'package:player/utils/games/GameLibraryService.dart';
import 'package:player/utils/games/GamePlatformSupport.dart';

String formatBytes(int bytes) {
  const units = ['B', 'kB', 'MB', 'GB', 'TB'];
  var value = bytes.toDouble();
  var unit = 0;
  while (value >= 1000 && unit < units.length - 1) {
    value /= 1000;
    unit++;
  }
  final digits = unit == 0 ? 0 : (value < 10 ? 1 : 0);
  return '${value.toStringAsFixed(digits)} ${units[unit]}';
}

/// Everything downloaded for one server, grouped the way it was browsed
/// (album, show, podcast, audiobook, movie), playable without the server.
/// Lives on the root router so it renders when the server shell cannot.
@RoutePage()
class DownloadsPage extends StatefulWidget {
  const DownloadsPage({
    super.key,
    @PathParam('serverName') required this.serverName,
    this.inShell = false,
  });

  final String serverName;

  /// Rendered inside the server shell (via ServerDownloadsPage): navigate
  /// within it, so the mini player and navigation bar stay.
  final bool inShell;

  @override
  State<DownloadsPage> createState() => _DownloadsPageState();
}

class _Group {
  _Group(this.kind, this.id, this.title);
  final DownloadKind kind;
  final String id;
  final String title;
  final List<DownloadEntry> entries = [];

  int get bytes => sumUniqueBytes(entries);
  bool get playable => entries.any((e) => e.isComplete && !e.isReading);
  DateTime get newest => entries
      .map((e) => e.createdAt)
      .reduce((a, b) => a.isAfter(b) ? a : b);
}

class _DownloadsPageState extends State<DownloadsPage> {
  bool _ready = false;

  /// The photos kept offline for this server. Loaded on the side: the page
  /// must not wait for it (its storage lookup never completes under a widget
  /// test, like every path_provider call).
  final ValueNotifier<List<OfflinePhoto>> _offlinePhotos = ValueNotifier(const []);

  void _loadOfflinePhotos() {
    PhotoOfflineStore.instance.list(widget.serverName).then((photos) {
      if (mounted) _offlinePhotos.value = photos;
    }).catchError((Object _) {});
  }

  /// Shows whose next episodes are kept downloaded, by show id.
  Map<String, AutoNextFollow> _follows = const {};

  @override
  void initState() {
    super.initState();
    _load();
    _loadOfflinePhotos();
    PhotoOfflineStore.instance.revision.addListener(_loadOfflinePhotos);
  }

  @override
  void dispose() {
    PhotoOfflineStore.instance.revision.removeListener(_loadOfflinePhotos);
    _offlinePhotos.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final service = DownloadService.instance;
    try {
      await service.ensureStarted();
      await service.store.load(widget.serverName);
      await OfflineProgressStore.instance.load(widget.serverName);
      if (kGamesSupported) {
        await GameLibraryService.instance.ensureStarted();
        await GameLibraryService.instance.store.load(widget.serverName);
      }
      await _loadFollows();
    } catch (e, stackTrace) {
      // One store that cannot be read (a damaged manifest, a games folder on
      // an unplugged disk) must not leave the page on its spinner forever:
      // show what did load.
      LoggerService().logger.w('Downloads page loaded partially: $e',
          stackTrace: stackTrace);
    }
    if (!mounted) return;
    setState(() => _ready = true);
    // Opening this page is a good moment to catch up on episodes watched
    // elsewhere: drop the watched ones and fetch what comes next.
    unawaited(AutoNextService.instance.runAll(widget.serverName));
  }

  Future<void> _loadFollows() async {
    final follows = await AutoNextPreferences.all(widget.serverName);
    if (mounted) setState(() => _follows = follows);
  }

  Future<void> _configureAutoNext(BuildContext context, _Group g) async {
    await configureAutoNext(context,
        serverName: widget.serverName, showId: g.id, title: g.title);
    await _loadFollows();
  }

  List<_Group> _groups(List<DownloadEntry> entries) {
    final map = <String, _Group>{};
    for (final e in entries) {
      // A book's chapters and its epub/comic files form one group.
      final key = e.kind == DownloadKind.chapter || e.kind == DownloadKind.book
          ? 'book:${e.groupId}'
          : '${e.kind.name}:${e.groupId}';
      map.putIfAbsent(key, () => _Group(e.kind, e.groupId, e.groupTitle))
          .entries
          .add(e);
    }
    final groups = map.values.toList()
      ..sort((a, b) => b.newest.compareTo(a.newest));
    for (final g in groups) {
      g.entries.sort((a, b) => a.sortKey.compareTo(b.sortKey));
    }
    return groups;
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final service = DownloadService.instance;
    return Scaffold(
      appBar: AppBar(
        title: Text(loc.downloads),
        actions: [
          ValueListenableBuilder<bool>(
            valueListenable: service.paused,
            builder: (context, paused, _) => IconButton(
              icon: Icon(paused ? Icons.play_arrow : Icons.pause),
              tooltip: paused ? loc.resumeAllDownloads : loc.pauseAllDownloads,
              onPressed: () =>
                  paused ? service.resumeAll() : service.pauseAll(),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.sync),
            tooltip: loc.syncOfflineProgress,
            onPressed: () => _sync(context),
          ),
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            tooltip: loc.downloadSettings,
            onPressed: () => widget.inShell
                ? AutoRouter.of(context).push(ServerDownloadSettingsRoute())
                : AutoRouter.of(context)
                    .push(DownloadSettingsRoute(serverName: widget.serverName)),
          ),
        ],
      ),
      body: !_ready
          ? const Center(child: CircularProgressIndicator())
          : ListenableBuilder(
              listenable: Listenable.merge([
                service.revision,
                if (kGamesSupported) GameLibraryService.instance.revision,
                _offlinePhotos,
              ]),
              builder: (context, _) {
                final entries = service.entriesFor(widget.serverName);
                final installs = _gameInstalls();
                if (entries.isEmpty && installs.isEmpty && _offlinePhotos.value.isEmpty) {
                  return _empty(context);
                }
                // Automatically cached music sits under one "Music cache"
                // entry (albums, then tracks); everything else is its own group.
                final cached = entries
                    .where((e) => e.kind == DownloadKind.track && !e.pinned)
                    .toList();
                final groups = _groups(
                    entries.where((e) => !cached.contains(e)).toList());
                return ListView(
                  padding: const EdgeInsets.all(16.0),
                  children: [
                    SettingsIntro(loc.downloadsIntro),
                    _foregroundOnlyBanner(context),
                    _networkBanner(context),
                    _summary(context, entries, installs),
                    const SizedBox(height: 8),
                    if (cached.isNotEmpty) _cacheTile(context, cached),
                    for (final g in groups) _groupTile(context, g),
                    PhotoOfflineTile(serverName: widget.serverName, photos: _offlinePhotos.value),
                    if (installs.isNotEmpty)
                      GameInstallsSection(
                        serverName: widget.serverName,
                        installs: installs,
                        inShell: widget.inShell,
                      ),
                  ],
                );
              },
            ),
    );
  }

  Widget _empty(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return SettingsEmptyState(
      icon: Icons.download_for_offline_outlined,
      title: loc.noDownloadsYet,
      message: loc.noDownloadsHint,
    );
  }

  /// iOS has no equivalent of the Android download foreground service
  /// (see DownloadWakelock), so downloads only run while the app is open.
  /// Say so where the user is looking at a queue that would otherwise seem
  /// to stall for no reason.
  Widget _foregroundOnlyBanner(BuildContext context) {
    if (!DownloadWakelock.supported) return const SizedBox.shrink();
    final loc = AppLocalizations.of(context)!;
    return Card(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: ListTile(
        leading: const Icon(Icons.info_outline),
        title: Text(loc.downloadsKeepAppOpen),
        subtitle: Text(loc.downloadsKeepAppOpenHint),
      ),
    );
  }

  /// Shown while the download network policy holds the queue back, so a
  /// blocked queue does not read as an idle one.
  Widget _networkBanner(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return ValueListenableBuilder<bool>(
      valueListenable: DownloadService.instance.waitingForNetwork,
      builder: (context, waiting, _) {
        if (!waiting) return const SizedBox.shrink();
        return Card(
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          child: ListTile(
            leading: const Icon(Icons.cloud_off_outlined),
            title: Text(loc.downloadsWaitingForNetwork),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => widget.inShell
                ? AutoRouter.of(context).push(ServerDownloadSettingsRoute())
                : AutoRouter.of(context)
                    .push(DownloadSettingsRoute(serverName: widget.serverName)),
          ),
        );
      },
    );
  }

  /// The game installs of this server, when games can be played here.
  List<GameInstall> _gameInstalls() {
    if (!kGamesSupported) return const [];
    return [
      for (final (server, install) in GameLibraryService.instance.store.all())
        if (server == widget.serverName) install
    ];
  }

  Widget _summary(BuildContext context, List<DownloadEntry> entries, List<GameInstall> installs) {
    final loc = AppLocalizations.of(context)!;
    final total = sumUniqueBytes(entries) + GameInstallsSection.bytesOf(installs);
    final active = entries.where((e) => e.isActive).length + installs.where((i) => i.isActive).length;
    return Card(
      child: ListTile(
        leading: const Icon(Icons.storage_outlined),
        title: Text(loc.storageUsed(formatBytes(total))),
        subtitle: Text([
          loc.downloadItemsCount(entries.length + installs.length),
          if (active > 0) '${loc.downloadStatusDownloading}: $active',
        ].join(' · ')),
      ),
    );
  }

  /// The music cache as one entry: its albums inside, their tracks below.
  Widget _cacheTile(BuildContext context, List<DownloadEntry> cached) {
    final loc = AppLocalizations.of(context)!;
    final albums = _groups(cached);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        leading: const SizedBox(
          width: 48,
          height: 48,
          child: Icon(Icons.library_music_outlined),
        ),
        title: Text(loc.musicCache),
        subtitle: Text(
            '${loc.downloadItemsCount(cached.length)} · ${formatBytes(sumUniqueBytes(cached))}'),
        children: [
          for (final g in albums)
            Padding(
              padding: const EdgeInsets.only(left: 16),
              child: _groupTile(context, g, nested: true),
            ),
        ],
      ),
    );
  }

  Widget _groupTile(BuildContext context, _Group g, {bool nested = false}) {
    final loc = AppLocalizations.of(context)!;
    final service = DownloadService.instance;
    final first = g.entries.firstWhere((e) => e.artworkFile != null,
        orElse: () => g.entries.first);
    final follow = g.kind == DownloadKind.episode ? _follows[g.id] : null;
    final art = service.localArtworkFor(widget.serverName, first.mediaFileId);
    final tile = ExpansionTile(
        leading: SizedBox(
          width: 48,
          height: 48,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: art != null && File(art).existsSync()
                ? Image.file(File(art), fit: BoxFit.cover)
                : ColoredBox(
                    color: Theme.of(context).colorScheme.surfaceContainerHighest,
                    child: Icon(_kindIcon(g.kind)),
                  ),
          ),
        ),
        title: Text(g.title, maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Text([
          loc.downloadItemsCount(g.entries.length),
          formatBytes(g.bytes),
          if (follow != null) loc.autoNextFollowing(follow.count),
        ].join(' · ')),
        trailing: Row(mainAxisSize: MainAxisSize.min, children: [
          if (g.kind == DownloadKind.episode)
            TvFocusable(
              onTap: () => _configureAutoNext(context, g),
              child: IconButton(
                icon: Icon(Icons.autorenew,
                    color: follow == null
                        ? null
                        : Theme.of(context).colorScheme.primary),
                tooltip: loc.autoNextTitle,
                onPressed: () => _configureAutoNext(context, g),
              ),
            ),
          if (g.playable)
            TvFocusable(
              onTap: () =>
                  _play(context, g, g.entries.firstWhere((e) => e.isComplete)),
              child: IconButton(
                icon: const Icon(Icons.play_circle_outline),
                tooltip: loc.playOffline,
                onPressed: () => _play(
                    context, g, g.entries.firstWhere((e) => e.isComplete)),
              ),
            ),
        ]),
        children: [for (final e in g.entries) _entryTile(context, g, e)],
    );
    if (nested) return tile;
    return Card(clipBehavior: Clip.antiAlias, child: tile);
  }

  Widget _entryTile(BuildContext context, _Group g, DownloadEntry e) {
    final loc = AppLocalizations.of(context)!;
    final service = DownloadService.instance;
    final status = switch (e.status) {
      DownloadStatus.queued => loc.downloadStatusQueued,
      DownloadStatus.paused => loc.downloadStatusQueued,
      DownloadStatus.downloading => loc.downloadStatusDownloading,
      DownloadStatus.complete => null,
      DownloadStatus.failed => e.error == 'no-space'
          ? loc.downloadNoSpace
          : e.retryable
              ? loc.downloadRetryLater
              : loc.downloadFailedLocal(e.error ?? ''),
    };
    final progress = OfflineProgressStore.instance.get(widget.serverName, e.key);
    if (e.isReading) return _readingTile(context, e);
    final shared = e.kind == DownloadKind.episode
        ? EpisodeParts.sharedNumbers(e.queueItem.episode?.mediaFile?.firstOrNull
            ?.episodes
            ?.map((x) => x.number))
        : null;
    final resumable = progress != null && !progress.finished && e.isComplete;
    final parts = [
      if (e.subtitle != null && e.subtitle!.isNotEmpty) e.subtitle!,
      if (shared != null) EpisodeParts.label(loc, shared),
      if (e.durationMs > 0) DurationUtil.format(Duration(milliseconds: e.durationMs)),
      if (e.bytes > 0) formatBytes(e.bytes),
      if (resumable)
        loc.downloadResumeAt(
            DurationUtil.format(Duration(milliseconds: progress.positionMs))),
      ?status,
    ];
    return TvFocusable(
      onTap: e.isComplete
          ? () => _play(context, g, e)
          : e.status == DownloadStatus.failed
              ? () => service.retry(widget.serverName, e.key)
              : null,
      child: ListTile(
        dense: true,
        leading: SizedBox(
          width: 24,
          child: Center(
            child: DownloadStatusIcon(
                serverName: widget.serverName,
                kind: e.kind,
                mediaId: e.mediaId,
                size: 20),
          ),
        ),
        title: Text(e.title, maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Text(parts.join(' · '),
            maxLines: 2, overflow: TextOverflow.ellipsis),
        trailing: MenuAnchor(
          menuChildren: [
            if (e.status == DownloadStatus.failed)
              MenuItemButton(
                onPressed: () => service.retry(widget.serverName, e.key),
                child: ListTile(
                    leading: const Icon(Icons.refresh),
                    title: Text(loc.retryDownload)),
              ),
            MenuItemButton(
              onPressed: () => service.remove(widget.serverName, e.key),
              child: ListTile(
                  leading: const Icon(Icons.delete_outline),
                  title: Text(e.isActive ? loc.cancelDownload : loc.removeDownload)),
            ),
          ],
          builder: (context, controller, _) => IconButton(
            tooltip: AppLocalizations.of(context)?.moreOptions,
            icon: const Icon(Icons.more_vert),
            onPressed: () =>
                controller.isOpen ? controller.close() : controller.open(),
          ),
        ),
        onTap: e.isComplete
            ? () => _play(context, g, e)
            : e.status == DownloadStatus.failed
                ? () => service.retry(widget.serverName, e.key)
                : null,
      ),
    );
  }

  Widget _readingTile(BuildContext context, DownloadEntry e) {
    final loc = AppLocalizations.of(context)!;
    final service = DownloadService.instance;
    final status = switch (e.status) {
      DownloadStatus.queued || DownloadStatus.paused => loc.downloadStatusQueued,
      DownloadStatus.downloading => loc.downloadStatusDownloading,
      DownloadStatus.complete => null,
      DownloadStatus.failed => e.error == 'no-space'
          ? loc.downloadNoSpace
          : e.retryable
              ? loc.downloadRetryLater
              : loc.downloadFailedLocal(e.error ?? ''),
    };
    final parts = [
      e.format?.name.toUpperCase() ?? '',
      if (e.mediaOverlays) loc.readAloudEdition,
      if (e.pageCount != null && e.format != BookFormat.epub) '${e.pageCount} p.',
      if (e.bytes > 0) formatBytes(e.bytes),
      ?status,
    ];
    return TvFocusable(
      onTap: e.isComplete ? () => _read(context, e) : null,
      child: ListTile(
        dense: true,
        leading: SizedBox(
          width: 24,
          child: Center(
            child: DownloadStatusIcon(
                serverName: widget.serverName,
                kind: e.kind,
                mediaId: e.mediaId,
                size: 20),
          ),
        ),
        title: Text(e.title, maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Text(parts.where((p) => p.isNotEmpty).join(' · '),
            maxLines: 2, overflow: TextOverflow.ellipsis),
        trailing: MenuAnchor(
          menuChildren: [
            if (e.status == DownloadStatus.failed)
              MenuItemButton(
                onPressed: () => service.retry(widget.serverName, e.key),
                child: ListTile(
                    leading: const Icon(Icons.refresh),
                    title: Text(loc.retryDownload)),
              ),
            MenuItemButton(
              onPressed: () => service.remove(widget.serverName, e.key),
              child: ListTile(
                  leading: const Icon(Icons.delete_outline),
                  title: Text(e.isActive ? loc.cancelDownload : loc.removeDownload)),
            ),
          ],
          builder: (context, controller, _) => IconButton(
            tooltip: AppLocalizations.of(context)?.moreOptions,
            icon: const Icon(Icons.more_vert),
            onPressed: () =>
                controller.isOpen ? controller.close() : controller.open(),
          ),
        ),
        onTap: e.isComplete ? () => _read(context, e) : null,
      ),
    );
  }

  void _read(BuildContext context, DownloadEntry e) {
    if (widget.inShell) {
      // The shell's own reader routes (they find the local mirror too).
      final PageRouteInfo route = e.format == BookFormat.epub
          ? ReaderRoute(
              bookId: e.groupId,
              mediaFileId: e.mediaFileId,
              nodeUrl: e.nodeUrl,
              title: e.title)
          : ComicReaderRoute(
              bookId: e.groupId,
              mediaFileId: e.mediaFileId,
              nodeUrl: e.nodeUrl,
              title: e.title);
      AutoRouter.of(context).push(route);
      return;
    }
    final PageRouteInfo route = e.format == BookFormat.epub
        ? OfflineReaderRoute(
            serverName: widget.serverName,
            bookId: e.groupId,
            mediaFileId: e.mediaFileId,
            nodeUrl: e.nodeUrl,
            title: e.title)
        : OfflineComicReaderRoute(
            serverName: widget.serverName,
            bookId: e.groupId,
            mediaFileId: e.mediaFileId,
            nodeUrl: e.nodeUrl,
            title: e.title);
    context.router.root.push(route);
  }

  static IconData _kindIcon(DownloadKind kind) => switch (kind) {
        DownloadKind.track => Icons.album_outlined,
        DownloadKind.chapter => Icons.menu_book_outlined,
        DownloadKind.podcastEpisode => Icons.podcasts,
        DownloadKind.movie => Icons.movie_outlined,
        DownloadKind.episode => Icons.tv_outlined,
        DownloadKind.book => Icons.auto_stories_outlined,
      };

  Future<void> _play(BuildContext context, _Group g, DownloadEntry start) async {
    final server = widget.serverName;
    final pq = LocalPlayQueue.build(server, g.entries,
        startKey: start.key, progress: OfflineProgressStore.instance);
    if (pq.playQueueItems?.isEmpty ?? true) return;
    final isVideo =
        start.kind == DownloadKind.movie || start.kind == DownloadKind.episode;
    int? startMs;
    final local = OfflineProgressStore.instance.get(server, start.key);
    if (isVideo) {
      final item = start.queueItem;
      // An episode inside a multi-episode file lives in [startMs, endMs) of
      // the file; positions outside its slice belong to a sibling.
      final part = EpisodeParts.bounds(item.episode);
      bool inSlice(int ms) =>
          part == null || (ms >= part.startMs && ms < part.endMs);
      if (local != null && !local.finished && inSlice(local.positionMs)) {
        startMs = local.positionMs;
      } else {
        final movieWs = item.movie?.watchStatus?.firstOrNull;
        final episodeWs = item.episode?.watchStatus?.firstOrNull;
        if (movieWs != null && !movieWs.watched) {
          startMs = movieWs.progressInMilliseconds;
        } else if (episodeWs != null &&
            !episodeWs.watched &&
            inSlice(episodeWs.progressInMilliseconds)) {
          startMs = episodeWs.progressInMilliseconds;
        } else {
          startMs = part?.startMs;
        }
      }
    }
    if (isVideo) {
      // Not awaited: push() completes when the page is popped again, and
      // playback must start while it is showing.
      unawaited(AutoRouter.of(context).push(widget.inShell
          ? ServerLocalVideoRoute()
          : LocalVideoRoute(serverName: server)));
    }
    await MediaPlayerHandler.instance.startLocalPlayQueue(server, pq,
        startItemId: pq.currentItemId, startTimeMs: startMs, openPlayer: !isVideo);
  }

  Future<void> _sync(BuildContext context) async {
    final loc = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final n = await OfflineSyncService.trySync(widget.serverName, force: true);
    messenger.showSnackBar(SnackBar(content: Text(loc.offlineProgressSynced(n))));
  }
}
