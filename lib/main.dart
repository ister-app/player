import 'dart:async';
import 'dart:io' show Platform, exit;
import 'package:audio_service/audio_service.dart';
import 'package:flutter/scheduler.dart' show SchedulerBinding;
import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoPageTransitionsBuilder;
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'utils/url_strategy_stub.dart'
    if (dart.library.html) 'utils/url_strategy_web.dart';
import 'utils/mpris_stub.dart' if (dart.library.io) 'utils/mpris_linux.dart';
import 'package:media_kit/media_kit.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:auto_route/auto_route.dart';
import 'package:player/components/TvBackKeyHandler.dart';
import 'package:player/routes/AppRouter.dart';
import 'package:player/routes/AppRouter.gr.dart';
import 'package:player/utils/ImageCacheConfig.dart';
import 'package:player/utils/NotificationArtCache.dart';
import 'package:player/utils/AppLogStore.dart';
import 'package:player/utils/AppMessenger.dart';
import 'package:player/utils/ClientManager.dart';
import 'package:player/utils/GraphQLCacheStore.dart';
import 'package:player/utils/WellKnownService.dart';
import 'package:player/utils/LanguageService.dart';
import 'package:player/utils/LoggerService.dart';
import 'package:player/utils/MediaPlayerHandler.dart';
import 'package:player/utils/GamepadNavigationService.dart';
import 'package:player/utils/PlatformService.dart';
import 'package:player/utils/TvDirectionalFocusPolicy.dart';
import 'package:player/utils/TvInputCommands.dart';

import 'l10n/app_localizations.dart';
import 'utils/background/BackgroundModeService.dart';
import 'utils/background/BackgroundPreferences.dart';
import 'utils/download/DownloadForegroundService.dart';
import 'utils/download/DownloadWakelock.dart';
import 'utils/download/DownloadService.dart';
import 'utils/games/GameLibraryService.dart';
import 'utils/photos/PhotoBackupService.dart';
import 'utils/games/GamePlatformSupport.dart';
import 'utils/download/MusicCacheService.dart';

Future<void> main([List<String> args = const []]) async {
  configureUrlStrategy();
  if (kIsWeb) {
    const isRunningWithWasm = bool.fromEnvironment('dart.tool.dart2wasm');
    LoggerService().logger.d('Is running in wasm: $isRunningWithWasm');
  }
  WidgetsFlutterBinding.ensureInitialized();
  // One instance per desktop session, decided before anything opens a file
  // (the GraphQL cache boxes do not survive two writers): with the window
  // hidden to the tray, launching the app again is how the user gets it back,
  // and that launch must wake the running one instead of starting a second.
  // Not in debug builds — a `flutter run` next to the installed app, and the
  // integration tests, each want their own process.
  if (kBackgroundModeSupported &&
      !kDebugMode &&
      Platform.environment['ISTER_ALLOW_MULTIPLE'] != '1' &&
      !BackgroundModeService.instance.acquireSingleInstance(args)) {
    exit(0);
  }
  // Mirror every log line into the rolling on-disk log (exported from the
  // settings page) and route uncaught errors through it, before the awaited
  // init below so boot failures are captured too.
  unawaited(AppLogStore.instance.install());
  // Chain, don't replace: in production the previous handler is Flutter's
  // own presentError, so nothing changes there. Under `flutter test` it is the
  // test binding's handler, and that one *must* keep seeing errors — the
  // binding asserts, inside its uncaught-error path, that its handler recorded
  // the failure, and when an app-installed handler has swallowed it the
  // assertion fires in the error handler itself and the test never completes.
  // Every failing integration test then turned into a silent hang until the
  // CI's per-file kill instead of a reported failure (the doc tour, 2026-09).
  final previousOnError = FlutterError.onError ?? FlutterError.presentError;
  FlutterError.onError = (details) {
    LoggerService().logger.e('Uncaught Flutter error',
        error: details.exception, stackTrace: details.stack);
    previousOnError(details);
  };
  final previousDispatcherOnError = PlatformDispatcher.instance.onError;
  PlatformDispatcher.instance.onError = (error, stack) {
    LoggerService().logger
        .e('Uncaught error', error: error, stackTrace: stack);
    return previousDispatcherOnError?.call(error, stack) ?? false;
  };
  LoggerService().logger.i("Starting Ister Player");
  // Before anything can resolve an image — the audio handler publishes artwork
  // as soon as a session is restored.
  ImageCacheConfig.install();
  // Init the client manager and wait until lastClientUsed is loaded
  ClientManager.instance;
  await ClientManager.ensureInitialized();
  // Open the per-server GraphQL caches before anything can build a client —
  // createClient is synchronous and a server without an open box falls back to
  // an in-memory store for the rest of the run.
  await GraphQLCacheStore.ensureInitialized();
  // Populate the in-memory well-known cache before the first frame. A cold web
  // load can land straight on a root deep link (e.g. a restored `/remote/...`
  // URL) that reaches ClientManager.createClient synchronously in initState,
  // before any page has run WellKnownService.fetch — without this the missing
  // cache entry throws and a release web build renders the crash as a grey
  // screen.
  await WellKnownService.hydrateCacheFromPrefs();
  final initialServer = ClientManager.instance.lastClientUsed;
  // The track menu labels languages from a synchronous function, so both
  // language tables have to be in memory before anything renders.
  await LanguageService().ensureLoaded();
  registerLanguageDataLicenses();
  // Detect TV mode (Android TV / gamescope / user toggle) up front so the UI
  // can branch synchronously in build().
  await PlatformService.ensureInitialized();
  if (PlatformService.isTvModeSync) {
    // Only valid from here: TV detection is what decides the tighter budget.
    PaintingBinding.instance.imageCache.maximumSizeBytes =
        ImageCacheConfig.maxBytesTv;
    // Android defaults to "touch" focus-highlight mode and doesn't reliably
    // flip to "traditional" for a D-pad remote, leaving focus rings invisible.
    // Force traditional so every focusable (buttons, tiles, nav) shows where
    // the selection is.
    FocusManager.instance.highlightStrategy =
        FocusHighlightStrategy.alwaysTraditional;
    // Native controller input, desktop TV mode only. Android TV already
    // delivers the D-pad as key events (running both would double every
    // press), and outside TV mode there are no focus highlights to follow.
    if (!kIsWeb &&
        !PlatformService.isAndroidTvSync &&
        (Platform.isLinux || Platform.isWindows || Platform.isMacOS)) {
      GamepadNavigationService.instance.install();
    }
  }
  // Necessary initialization for package:media_kit.
  MediaKit.ensureInitialized();

  // Linux media controls (MPRIS). Must run before AudioService.init, which
  // configures the platform side.
  configureMpris();

  // store this in a singleton
  await AudioService.init(
    builder: () => MediaPlayerHandler.instance,
    // The platform re-fetches artwork from the published artUri, which carries
    // the stream token; without a token-free cache key every rotation stored
    // the same cover again.
    cacheManager: NotificationArtCache(),
    config: AudioServiceConfig(
      androidNotificationChannelId: 'app.ister.player.channel.audio',
      androidNotificationChannelName: 'Ister Player',
      // Keep the foreground service alive while paused / between tracks. On
      // Android 16 a backgrounded app may not restart a foreground service, so
      // tearing it down on every pause would block the next track from playing
      // until the app is reopened. (androidNotificationOngoing is incompatible
      // with this and unnecessary — the service stays foreground regardless.)
      androidStopForegroundOnPause: false,
      // Tell Android Auto we emit content-style hints; browse nodes opt into
      // grid rendering per item (see IsterMediaService).
      androidBrowsableRootExtras: <String, dynamic>{
        'android.media.browse.CONTENT_STYLE_SUPPORTED': true,
        'android.media.browse.CONTENT_STYLE_BROWSABLE_HINT': 1,
        'android.media.browse.CONTENT_STYLE_PLAYABLE_HINT': 1,
      },
    ),
  );

  await hideMprisUntilPlayback();

  // Close-to-tray, the tray icon and (with `--background`) a start without a
  // window; also announces this device to every server so it is a "play on"
  // target without a page having been opened.
  if (kBackgroundModeSupported) {
    await BackgroundModeService.instance.ensureStarted(args);
    // With the close button hiding the window, Ctrl+Q is the keyboard's way
    // to really quit. macOS has ⌘Q from its own menu, which terminates.
    if (!Platform.isMacOS) {
      HardwareKeyboard.instance.addHandler((event) {
        if (event is! KeyDownEvent ||
            event.logicalKey != LogicalKeyboardKey.keyQ ||
            !HardwareKeyboard.instance.isControlPressed ||
            !BackgroundModeService.instance.keepRunning.value) {
          return false;
        }
        unawaited(BackgroundModeService.instance.quit());
        return true;
      });
    }
  }

  // Resume queued downloads and make completed ones playable (no-op on web).
  unawaited(DownloadForegroundService.install());
  // iOS has no foreground service; the best it can do is keep the screen on.
  unawaited(DownloadWakelock.install());
  // Game installs form their own queue; an install the previous run left
  // half-way continues now (desktop only, where games can be played).
  if (kGamesSupported) unawaited(GameLibraryService.instance.ensureStarted());
  // Re-arms the background schedule and backs up what is new; a no-op where
  // there is no camera roll (everything but Android and iOS).
  unawaited(PhotoBackupService.instance.ensureStarted());
  unawaited(DownloadService.instance.ensureStarted().then((_) {
    MusicCacheService.instance.ensurePeriodic();
    for (final server in DownloadService.instance.store.loadedServers) {
      MusicCacheService.instance.schedule(server, delay: const Duration(seconds: 15));
    }
  }));

  // Frame-pacing probe: forces a frame every vsync and logs the achieved rate
  // once per second. For diagnosing compositor pacing on devices without
  // DevTools access (SteamOS game mode runs at ~10fps for reasons a nested
  // gamescope does not reproduce) — enable from Steam launch options with
  // `--env=ISTER_FPS_PROBE=1` on the flatpak run command.
  if (!kIsWeb && Platform.environment['ISTER_FPS_PROBE'] == '1') {
    var frames = 0;
    var last = DateTime.now();
    SchedulerBinding.instance.addPersistentFrameCallback((_) {
      frames++;
      final now = DateTime.now();
      if (now.difference(last) >= const Duration(seconds: 1)) {
        // Through the logger so it lands in the exportable on-disk log — in
        // game mode there is no console to read stdout from.
        LoggerService().logger.i('FPS_PROBE: $frames');
        frames = 0;
        last = now;
      }
      SchedulerBinding.instance.scheduleFrame();
    });
    SchedulerBinding.instance.scheduleFrame();
  }

  runApp(Main(initialServer: initialServer));
}

/// Page transitions with snapshotting switched off.
///
/// The default zoom transition rasterises the outgoing page once via
/// `OffsetLayer.toImageSync()`. A `TextureLayer` — the video surface — does not
/// report itself as unrasterisable the way a platform view does, so it is
/// dragged into that snapshot; the engine then paints it with a `PaintContext`
/// that carries neither an Impeller nor a Skia context and dereferences the
/// null `GrDirectContext`, segfaulting the raster thread. Leaving a video page
/// (e.g. tapping "home" mid-playback) therefore killed the app. Painting the
/// page live instead looks identical and costs nothing here.
const _pageTransitionsTheme = PageTransitionsTheme(
  builders: <TargetPlatform, PageTransitionsBuilder>{
    TargetPlatform.linux: ZoomPageTransitionsBuilder(allowSnapshotting: false),
    TargetPlatform.windows:
        ZoomPageTransitionsBuilder(allowSnapshotting: false),
    // Android's predictive-back builder falls back to the same zoom
    // transition, and its external textures crash the same way.
    TargetPlatform.android:
        ZoomPageTransitionsBuilder(allowSnapshotting: false),
    // The Cupertino slide does not rasterise the outgoing page, so the Apple
    // platforms need no opt-out — but they must be listed. Supplying `builders`
    // replaces the default map, and a platform missing from it falls back to
    // *zoom* (with snapshotting on) for everything except iOS. Leaving macOS
    // out therefore both loses its native transition and reintroduces the crash.
    TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
    TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
  },
);

/// Keeps a snackbar's action on the same line as its text.
///
/// Material moves the action to a second row once its label is wider than a
/// quarter of the bar — *and* then still reserves 40% of the width beside the
/// text, so the text wraps too. A Dutch "Ongedaan maken" trips that at every
/// phone width, turning a one-line snackbar into a 110px block. At 1.0 the
/// action always stays inline and the text simply takes what is left, wrapping
/// only when it genuinely does not fit.
const appSnackBarTheme = SnackBarThemeData(actionOverflowThreshold: 1.0);

/// The stack the app boots into when [lastServer] was already in use, for a
/// launch that carries no deep link of its own.
///
/// Built from the route rather than from the path `/server/<name>`: a path
/// deep link also prefix-matches "/", which would leave [HomeRoute] — the
/// server list — sitting underneath the server's shell, so the Android back
/// button would surface that list instead of leaving the app. Going through
/// the route also keeps a server identifier that contains a path
/// (`localhost:8080/api`) out of a URL round-trip it does not survive.
DeepLink bootDeepLink(PlatformDeepLink platformDeepLink, String lastServer) {
  if (platformDeepLink.path.isEmpty || platformDeepLink.path == '/') {
    return DeepLink.single(ServerHomeRoute(serverName: lastServer));
  }
  return platformDeepLink;
}

class Main extends StatefulWidget {
  const Main({super.key, this.initialServer});

  final String? initialServer;

  @override
  State<Main> createState() => _MainState();
}

class _MainState extends State<Main> {
  late final AppRouter _appRouter;
  late final RouterConfig<UrlState> _routerConfig;
  late final AppLifecycleListener _lifecycleListener;

  @override
  void initState() {
    super.initState();
    // Doze / a network switch while backgrounded can leave the GraphQL
    // websocket half-open: HTTP recovers per request, but the socket never
    // errors and every subscription silently freezes. Resume is exactly when
    // that state becomes user-visible, so force a reconnect cycle here — the
    // socket client re-registers all live subscriptions on the new connection.
    _lifecycleListener = AppLifecycleListener(onStateChange: (state) {
      // The exported log otherwise cannot tell "the app was asleep" from
      // "nothing happened" — which is what a failed resume hinges on.
      LoggerService().logger.i('App lifecycle: ${state.name}');
    }, onResume: () {
      ClientManager.resetWebSockets();
      // Opening the app also heals a media notification that lost its metadata
      // when the system recreated the audio service underneath us.
      MediaPlayerHandler.instance.republishSession();
    });
    _appRouter = AppRouter();
    // The gamepad's B button pops through the same delegate as the keyboard
    // back keys (TvBackKeyHandler in build), music-player dismissal included.
    TvInputCommands.onBack = () => unawaited(_appRouter.delegate().popRoute());
    _routerConfig = _appRouter.config(
      deepLinkBuilder: widget.initialServer != null
          ? (platformDeepLink) =>
              bootDeepLink(platformDeepLink, widget.initialServer!)
          : null,
    );
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      // POST_NOTIFICATIONS is a runtime permission since targetSdk 33; without
      // it the audio_service foreground notification is silently suppressed.
      // Request after the first frame so an activity is attached — main() also
      // runs during headless audio-service restore, where there is none.
      // Android only on purpose: iOS drives the lock screen through
      // MPNowPlayingInfoCenter, which needs no runtime permission — only the
      // `audio` UIBackgroundModes entry in ios/Runner/Info.plist.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Permission.notification.request();
      });
    }
  }

  @override
  void dispose() {
    _lifecycleListener.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Ister',
      scaffoldMessengerKey: rootScaffoldMessengerKey,
      // In TV mode use directional navigation mode. Among other things it
      // tells widgets like Slider to only bind left/right to adjustment and let
      // up/down move focus out — so the progress bar no longer traps the D-pad.
      // The traversal policy keeps vertical D-pad moves inside the page's
      // scrollable while unvisited items remain, so below-the-fold content
      // (e.g. the season list on the show page) isn't shadowed by the mini
      // player bar.
      // The app renders with material_ui, but several packages (the media_kit
      // fork's video widget, graphql_flutter, audio_service, ...) still build
      // flutter/material widgets, which look up the *legacy* Theme and
      // MaterialLocalizations types. The bridge republishes ours under those
      // types; without it they assert "No MaterialLocalizations found".
      // ignore: deprecated_member_use -- deprecated by design (a migration aid), needed until those packages move.
      builder: (context, child) => MaterialUiCompatibilityBridge(
        child: PlatformService.isTvModeSync
            // The back-key handler makes Escape/GoBack/BrowserBack pop the
            // current route (Steam Input maps the gamepad's B to Escape;
            // Android TV's back arrives as a system pop and never gets here).
            // It goes through the delegate so the music-player overlay still
            // dismisses with its slide-down animation.
            ? TvBackKeyHandler(
                onBack: () => unawaited(_appRouter.delegate().popRoute()),
                child: FocusTraversalGroup(
                  policy: TvDirectionalFocusPolicy(),
                  child: MediaQuery(
                    data: MediaQuery.of(context)
                        .copyWith(navigationMode: NavigationMode.directional),
                    child: child ?? const SizedBox.shrink(),
                  ),
                ),
              )
            : child ?? const SizedBox.shrink(),
      ),
      localizationsDelegates: [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: [
        Locale('en'), // English
        Locale('nl'), // Dutch
      ],
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Color(0xFF4D7C0F)),
        brightness: Brightness.light,
        fontFamily: 'Roboto',
        pageTransitionsTheme: _pageTransitionsTheme,
        snackBarTheme: appSnackBarTheme,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Color(0xFF4D7C0F), brightness: Brightness.dark),
        brightness: Brightness.dark,
        fontFamily: 'Roboto',
        pageTransitionsTheme: _pageTransitionsTheme,
        snackBarTheme: appSnackBarTheme,
      ),
      routerConfig: _routerConfig,
    );
  }
}
