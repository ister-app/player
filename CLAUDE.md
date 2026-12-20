# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Commands

```bash
# Install dependencies
flutter pub get

# Run code generation (GraphQL types + routing) — required after changing .graphql files or @RoutePage annotations
dart run build_runner build

# Watch mode for code generation during development
dart run build_runner watch

# Run tests (single file: flutter test test/widget_test.dart)
flutter test
# CI runs them through ci/run-unit-tests.sh instead: the files that call
# MediaKit.ensureInitialized() (real libmpv) as a group of their own, with a PipeWire daemon
# started when none runs (without one mpv >= 0.41 hangs in ao_pipewire while enumerating
# audio devices — no `ao` setting avoids that), both groups under a watchdog that gdb-dumps
# and kills a test process stuck in native code. Works locally too.
# `flutter test` compiles nativeapi's C++ through a Dart build hook, which looks `clang` up on
# PATH and resolves symlinks: with ccache's compiler links first on PATH (Fedora:
# /usr/lib64/ccache) it ends up running `ccache -fPIC …` and fails with "Building native assets
# failed". Drop that directory from PATH for the test run:
#   PATH=$(echo "$PATH" | tr ':' '\n' | grep -v ccache | paste -sd:) flutter test

# Integration tests (integration_test/) — need the chart's kind deployment running and
# its port-forwards active (chart repo: `make up`, then ci/e2e/forward-for-player.sh,
# or `make player-e2e` from the chart repo does all of it):
flutter test integration_test -d linux --dart-define=ISTER_TEST_MODE=true

# Lint
flutter analyze

# Build
flutter build linux --release
flutter build apk --release
flutter build web --release
# Windows, macOS and iOS cannot be cross-built from Linux (MSVC resp. Xcode); CI builds these.
flutter build windows --release
flutter build macos --release
# iOS: workflow.yml compiles unsigned as a gate (--no-codesign); release-assets.yml builds a
# signed .ipa (App Store Connect API key in secrets, DEVELOPMENT_TEAM in the pbxproj) and
# uploads it to TestFlight. Local builds need a signing team (see README). macOS gets the same
# TestFlight treatment there (ad-hoc archive, cloud-signed .pkg via -exportArchive, altool -t
# macos) on top of the ad-hoc zip it always shipped.
flutter build ios --release

# Linux flatpak
flutter build linux
flatpak-builder --user --force-clean --install-deps-from=flathub builddir app.ister.Player.yaml
flatpak-builder --run builddir app.ister.Player.yaml ister

# Docs zip (markdown from doc/ + generated screenshots) — needs the same kind deployment
# and port-forwards as the integration tests, plus an X display (see doc/README.md for a
# podman Xvfb recipe on Wayland):
ci/build-docs.sh
```

Localizations (en/nl) are generated from `lib/l10n/app_*.arb` via `l10n.yaml` during a normal build; edit the `.arb` files, not `app_localizations*.dart`.

Do not remove the `analyzer.exclude` entries in `analysis_options.yaml` — without them the flatpak build dirs and plugin symlinks pull a vendored Flutter SDK into analysis and `flutter analyze` takes hours instead of seconds.

## Commits and releases

Commit subjects must follow [Conventional Commits](https://www.conventionalcommits.org/) (see `CONTRIBUTING.md`); a `commit-lint` job enforces it, and the nightly release workflow derives the version bump and release notes from the subjects. `feat` → minor, `fix`/`perf`/`refactor`/`test`/`docs`/`build`/`ci`/`chore` → patch, `!` or a `BREAKING CHANGE:` body → major. Never hand-edit `version` in `pubspec.yaml` — the release workflow writes it (`<semver>+<commit count>`).

`release.yml` cuts the release from what the Linux runner builds (web, apk, flatpak, docs) and
every step of its `publish` job can be repeated. Windows, macOS, iOS and the Pages deployment
come **after** the release exists, from `release-assets.yml`: each job checks out the release
tag, builds, and adds its asset with `gh release upload --clobber`. That workflow also runs
nightly and by hand (`gh workflow run release-assets.yml -f tag=vX.Y.Z -f platforms=all`) and
builds whatever the latest release still lacks, so a failed platform build is delivered later
without anybody acting — and stays red until it is. `ci-retry.yml` re-runs a failed run once
when every failed step is infrastructure (its allow-list of step names is the definition; a
new set-up step that can fail on the network belongs on it). Actions are pinned by commit sha
and runner images by version; Dependabot proposes the action bumps weekly.

## Integration tests and e2e pins

`integration_test/` runs the real app against the chart's kind deployment (server on
`localhost:8080/api`, mock OIDC issuer on `localhost:18081`): add-server flow, movie playback over
HLS, audiobook/podcast playback, epub reading with progress sync, read-aloud. The shared harness
(`integration_test/support/harness.dart`) mints a client-credentials JWT at the mock issuer and
installs it via `LoginManager.testTokenProvider` — a seam that is only consulted when built with
`--dart-define=ISTER_TEST_MODE=true`, because the interactive OIDC flow cannot run headless.
The CI and docs runs also pass `--dart-define=ISTER_MPV_AO=pulse` (`MpvAudioOutput.dart`): the
ubuntu-26.04 runners ship mpv 0.41, which autoprobes `pipewire` first, and with only a PulseAudio
daemon the second `open` in a process wedges the mpv core (main isolate stuck in
`mpv_get_property_string`); pinning the ao to the daemon that runs avoids it.
Navigate with `enterServerShell`/`pushRoute` (typed routes), never `pushPath`: a server identifier
containing a path (`localhost:8080/api`) breaks URL-based deep links. Call `trace('…')` at every
stop of a test: `flutter test -d linux` prints the app's output (stderr included) only once the
test *finishes*, so `trace` also appends to the file in `$E2E_TRACE_FILE`, which the CI loop tails
live, and `integration_test/support/hang_watchdog.dart` (armed by `bootApp`, a second isolate)
prints the main isolate's Dart stack via the VM service when the heartbeat or the traced step
stops moving. `bootApp` also wraps the error handlers so every `FlutterError` lands in the
trace live, and the wait helpers pump through `pumpOrFail`, which fails the test when no frame
arrives for 30 s. The app's `main()` must *chain* the `FlutterError.onError` it finds rather
than replace it: the test binding asserts inside its own uncaught-error path that its handler
saw the failure, and with the handler swallowed that assertion fires in the error handler and
the test never completes — every failing e2e then showed up as 12 minutes of silence instead of
a failure (that was the doc-tour "hang" of 2026-09; the trigger was the e2e postgres getting
OOM-killed at 512Mi, fixed in the chart). The CI loop in `workflow.yml` gives each file 12 minutes and takes a hang dump
(app `/proc` state, native threads via gdb, Xvfb screenshot → `e2e-hang` artifact) after 10 —
the doc tour used to hang ~1 in 8 runs right after its build, with nothing to debug.

`integration_test/doc_tour_test.dart` is not a functional test but the screenshot tour for the
user guide: one boot, every documentable screen, a `shot()` per stop, run once per locale (en/nl)
in a single app process — the tour switches the platform locale at runtime between passes, because
a second cold start (mpv/GL init on a fresh Xvfb) proved flaky. Screenshots are captured
*externally* with ImageMagick `import` on the app's X11 window (`takeScreenshot` has no Linux
implementation; X capture also gets the media_kit video texture) into `$DOC_SCREENSHOT_DIR` —
without that variable the tour runs shot-less. `ci/build-docs.sh` drives it under Xvfb,
validates every markdown image reference, and zips `doc/`; the `docs`
job in `release.yml` attaches the zip to the release. The fixture movies/episodes carry a silent
audio track on purpose (testdata `create_mkv.sh`): without one, mpv's only clock is the video
output and a GL-less player free-runs to EOF instantly.

`ci/e2e-pins.env` pins the chart release tag (or chart commit sha), testdata commit and
(optionally) server version the suite runs against; the `integration-e2e` job in `workflow.yml`
reads it. The release gate refuses to release when the pins are soft (a moving branch ref — a
`vX.Y.Z` tag or a full 40-char commit sha both pass, since a chart's e2e fixtures often depend on
an unreleased player and the two repos would otherwise deadlock) or when the pinned server
version has no release. A `-snapshot` pin is resolved by content, not by its number
(`ci/resolve-server-release.sh`): the oldest server release that contains the commit the snapshot
image was built from — `4.2.2-snapshot` became `5.0.0`, and guessing from the version failed the
nightly on every server major bump. The release commit writes that resolved version into the
pins, and the `docs` job re-runs the schema preflight against it.

## The media_kit fork and the libmpv builds

The player does not use upstream media_kit: `pubspec.yaml` pins **`ister-app/media-kit`** by commit
sha (`media_kit`, `media_kit_video`, `media_kit_libs_*`). That fork in turn pins libmpv builds from
three more `ister-app` repos — `libmpv-darwin-build` (macOS/iOS xcframeworks, by tag),
`libmpv-android-video-build` (per-ABI jars, by md5) and `libmpv-win32-video-cmake` (`mpv-dev-*.7z`,
by md5). Each of those has its own `CLAUDE.md`; local clones live in `~/Projecten/`.

Bumping anything in that chain means: build in the libmpv repo (CI only — none of them build on
this machine except Linux, which uses the system libmpv), publish a release, update the URL/md5 or
checksum in the media-kit fork, push, then re-pin the fork's sha here and run `flutter pub get`.

For the darwin pins specifically: the macOS/iOS builds consume libmpv through **SwiftPM**, so the
authoritative pins are the four `Package.swift` files (macos/ios × video/audio; the variant slug
differs per manifest — `macos-universal-audio-full` but `ios-universal-audio-default`, and
`-video-default` for both — so read each file's `libmpvArtifactBase` rather than assuming) —
each xcframework zip by url + sha256. The release assets' own `digest` field (`gh api
repos/ister-app/libmpv-darwin-build/releases/tags/<tag>` → `.assets[].digest`) is exactly the
sha256 SwiftPM wants, so a bump needs no downloads. The CocoaPods Makefiles carry a
parallel tarball pin that must be kept in sync but is effectively dead code, and the podspec's
`system("make")` swallows failures. A green macOS build therefore proves nothing about which
libmpv got embedded: after a bump, check the `LC_UUID` of `Mpv.framework` inside the released
`player-macos-*.zip` against the new libmpv release asset (this exact miss shipped v1.17.2 with
the old crashing mpv). The macOS TestFlight steps in `release-assets.yml` print exactly that
`dwarfdump --uuid` (plus the signed entitlements) for the archived app, so the `assets / macos`
job log of the release run is the place to read it off.

Platform notes that bit before:

- **Linux** uses the system libmpv (and the flatpak builds its own), so it never exercises these
  pins — a green Linux run says nothing about the other platforms.
- **macOS/iOS** shipped mpv 0.36 for a long time, which predates `--video-crop`: the auto-crop was
  silently dropped there while working everywhere else.
- **Android's** libmpv is built against API 24. Raising the app's `minSdk` above that is fine;
  lowering it below is not.
- **Windows** can be exercised from Linux by running the built `mpv.exe` under Proton's wine
  against a real stream — see that repo's `CLAUDE.md`.
- **iOS resolves libmpv through SwiftPM**, which is on by default on stable and is what the
  `ios/` project relies on: `Package.swift` pins each xcframework by url + sha256, so a bad
  download fails the build. The CocoaPods path does not — `media_kit_libs_ios_video`'s podspec
  runs `system("make")`, whose failures are swallowed, after which `media_kit_video` compiles
  its **stub** sources and you get an app with sound and a black picture. The `build-ios` job
  asserts `Mpv.framework` is actually in the bundle for exactly this reason. There is
  deliberately no `ios/Podfile`; Flutter generates one only if some plugin lacks an SPM manifest.
- **iOS "now playing"** needs a non-mixable `AVAudioSession`. mpv's audiounit output sets
  `MixWithOthers` itself every time it starts, and deactivates the session when it stops. So
  `MediaPlayerHandler`'s `Player` passes `iosManageAudioSession: false`, which maps to the
  `audiounit-skip-session-management` patch in `libmpv-darwin-build`, and `audio_session` owns the
  session. Without that flag the audio plays but there are no lock screen/Control Center controls.
  The About page's iOS audio debug section shows the effective category and options.
- ffmpeg ≥ 7 calls `psa_crypto_init()` on every TLS connection, so any libmpv built against
  mbedtls **must** enable `MBEDTLS_THREADING_C`, or the app aborts on a double free the moment
  several HLS connections open at once.

## Architecture Overview

This is a Flutter media player app for the "Ister" media management system. It supports multiple servers with OIDC authentication; browsing and playback of episodes, movies, music, podcasts and audiobooks/epubs; personal photo libraries with phone backup; and language preferences and watch-progress tracking. It ships for Android (incl. Android TV and Android Auto), Linux (flatpak), Windows, macOS, iOS and web.

### Layer Structure

**Pages** (`lib/pages/`) — Screen-level widgets decorated with `@RoutePage()`. Navigation uses `auto_route` with nested routes defined in `lib/routes/AppRouter.dart`. Route params like `:serverName`, `:showId`, `:episodeId` are passed via path; `@PathParam.inherit('serverName')` propagates the current server down the route tree.

**Components** (`lib/components/`) — Reusable widgets. `IsterPlayer` wraps the `media_kit` video widget. `CarouselItemView` is the shared tile for shows/movies/albums (optional `placeholderIcon` for items without artwork). `RecentCarouselView` subscribes to `PlayQueueService` streams for live progress updates.

**Services** (`lib/utils/`) — Singleton business logic:
- `ServerStore` — The configured server list (SharedPreferences `servers`) with `add`/`remove` (remove also drops well-known, login, stream token and client). `AddServerPage` (`/add-server`, root router) is the guided add flow: `normalizeServerInput` (`ServerAddress.dart`) strips scheme/trailing slash, `WellKnownService.probe` distinguishes found / not-an-Ister-server / unreachable, and nothing is saved until the user confirms the discovered name. `ServerList` (the overview) renders the welcome state when empty; `test/ux_screenshots_test.dart` renders these screens to PNG when `UX_SCREENSHOT_DIR` is set.
- `WellKnownService` — Server discovery: fetches `/.well-known/ister` (3 lines: name, OIDC url, server url), caches in memory + SharedPreferences. The in-memory cache **must** be populated before `ClientManager.createClient` runs; UI pages fetch it, and `LoginManager.waitForToken` bootstraps it for audio-service session restore.
- `ClientManager` — Per-server `GraphQLClient` instances wrapped in `ValueNotifier`. Auth tokens injected via `AuthLink` → `LoginManager.getToken`. `getHttpOrHttps` picks `http` only for localhost/IP hosts.
- `GraphQLCacheStore` — Disk-backed `Store`s for the per-server `GraphQLCache` (Hive, one box per server under `<app support>/graphql_cache`, opened in `main` before any client is built), so a restart repaints the last browsed content instead of empty shelves. Only helps the `cacheAndNetwork` pages; services deliberately stay `networkOnly`. Boxes are stamped with the app version and dropped on an upgrade (a new build may select different fields) or past an entry cap, and a box that fails to open falls back to `InMemoryStore` — the cache is an optimisation, never a correctness requirement.
- `LoginManager` — Per-server OIDC state (static, `Map`-keyed). Each `OidcUserManager` gets `id: serverUrl` so servers don't share token storage. Init is deduplicated via a futures map and retryable after failure; token refresh is deduplicated per server (refresh-token rotation).
- `StreamTokenService` — Short-lived per-server stream tokens appended to media/image URLs; self-refreshing timers with a minimum delay and retry-on-failure so the chain never dies silently.
- `PlayQueueService` — Fetches/creates/updates play queues on the server. Exposes a broadcast `StreamController<Fragment$fragmentPlayQueue>` for subscribers. Lookup helpers use `.where(...).firstOrNull` — items may legitimately be absent from a queue.
- `MediaPlayerHandler` — Singleton extending `BaseAudioHandler` (audio_service). Wraps the `media_kit` `Player` and handles every playable kind: episodes, movies, album tracks, podcast episodes and audiobook chapters (each has its own `startPlayQueueFor…`, and the queue item's non-null field discriminates). Long-form audio (podcasts, audiobooks) resumes at its recorded progress unless it already played to the end. Manages track selection (language preferences), a stall watchdog (`StallWatchdog`) that re-opens hung HLS loads at the stream-open position and re-opens *at the seek target* when an in-stream seek is still not playing after 20 s (the server starts a transcode at whatever segment is asked for, so a far seek normally plays within seconds), and progress sync: throttled to ~10s of position delta, flushed on pause/stop, and guarded by a generation counter (`_syncGeneration`) so in-flight responses can't revert a skip. UI must go through `handler.play()/pause()` — the in-video controls bypass this, which the watchdog compensates for.
- `UserSettingsService` — The user's playback settings (spoken/subtitle languages, direct play, transcode, max video height) as the **server** stores them, per user per server, with a local cache. `LanguagePreferences` and `PlaybackPreferences` are thin read/write facades over it — call those, not the GraphQL mutation. Defaults are direct play **on**, transcode **off** (server-side `UserSettingsService.defaults()`, mirrored by the client's fallbacks); web overrides both at playback (`kIsWeb` in `MediaPlayerHandler._resolveMediaUrl`) and shows both switches fixed and disabled, because a browser cannot direct play. `LanguageService` supplies the ISO 639-3 language table from `assets/`.
- `SearchService` — Wraps the `search` query; the server ranks across movies, shows, episodes, persons, albums and tracks and returns a union, so results are matched on `Query$search$search` subtypes.
- `ResilientSubscription` — Use this for GraphQL subscriptions instead of `client.subscribe` directly. `graphql`'s socket client only re-subscribes when the *socket* drops; a server-sent `complete`/`error` frame silently closes the Dart stream forever. This re-opens it with backoff.
- `PlatformService` — Cached Android TV (leanback) detection. The UI branches on it for focus highlights and remote-friendly controls; `TvFocusable` wraps tappable widgets for D-pad/keyboard reach.
- **Background mode** (`lib/utils/background/`, `lib/pages/BackgroundSettingsPage.dart`) — desktop only (`kBackgroundModeSupported`: Linux/Windows/macOS, not gamescope): with "keep running" on, closing the window hides it behind a tray icon so the computer stays a play-on/handoff/listen-along target, and "start at login" launches it with `--background`. `BackgroundModeService` holds the rules and talks to the windowing system only through `DesktopShell` (fake it in tests); the real one, `NativeDesktopShell`, is **nativeapi** (FFI, compiled from C++ by a Dart build hook — no plugin, no extra system packages; the Linux tray is a StatusNotifierItem over D-Bus). nativeapi is `dart:ffi`, so everything that imports it sits in `native_desktop_io.dart` behind a conditional import (`native_desktop_stub.dart` for web) — do not import it from anywhere else. `main` takes the **single-instance lock** before it opens any file (release builds only; `ISTER_ALLOW_MULTIPLE=1` opts out): a second launch exits and the running instance shows its window, which is the only way back on a desktop without a tray (GNOME without the AppIndicator extension — the settings page says so when `org.kde.StatusNotifierWatcher` has no owner). The **runners** decide whether the window appears, before Dart runs: Linux shows it on the first frame and not at all with `--background` (the view is realized either way, or the engine never renders), Windows skips its first-frame `Show()`, macOS cannot pass arguments to a login item and orders the window out when the launch Apple event says "login item". `HeadlessPresence` registers the device and opens the command channel for **every** configured server from `main` (with retries — a login beats the network), because a hidden start builds no `ServerHomePage`, which is where that otherwise happens. Start-at-login is `AutostartService`: the Background **portal** inside the Flatpak (the sandbox has no `~/.config/autostart`; the request handle is predicted from the bus name so the `Response` cannot be missed), nativeapi's `LaunchAtLogin` elsewhere (XDG `.desktop`, the `Run` key, `SMAppService`), re-applied on every start because the Windows zip can be moved. A remotely started video bumps `openVideoPageRequest`, which shows the window; a video on screen is paused when the window is hidden.
- **Epub reader** (`lib/utils/epub/`, `lib/pages/ReaderPage.dart`, `lib/components/reader/`) — Native, pure-Flutter (no webview; Linux has none). `EpubResourceClient` lazily fetches individual epub entries through the node's `/epub/{mediaFileId}/resource/` endpoint (stream-token auth, LRU cache); `EpubPackage` parses container.xml/OPF/nav/NCX client-side (the server persists no spine/TOC); `ChapterContent` splits a chapter into top-level blocks, and the block index is the locator coordinate (`ister:v1;spine=…;block=…` in the opaque `readingLocation` field — old web-reader epubcfi strings deliberately fail `EpubLocator.tryParse` and fall back to the progress fraction). `ReadingSyncService` uses the REST pair `GET /book-progress` / debounced `POST /reading-progress` (not the GraphQL `updateReadingProgress` mutation — REST carries the audiobook chapter mapping the server mirrors, so reading and listening resume in the same place); its audio⇄text mapping is sentence-exact via the SMIL timeline when it matches the audiobook chapter duration, interpolated otherwise. `ReadAloudController` plays EPUB 3 media overlays on a dedicated media_kit `Player` (clip-scheduled; pauses `MediaPlayerHandler` on start) with per-sentence highlighting in `ChapterView`.
- **Bitmap subtitles** (`lib/utils/subtitles/`, `lib/components/video_controls/BitmapSubtitleOverlay.dart`) — Blu-ray PGS / DVD VobSub tracks are pictures; the server serves them as `/hls/{mediaFileId}/bsub_{streamId}.json` (cue index, raw source-timeline milliseconds — no `sub-delay`-style offset) plus PNG sprite sheets, and the app draws them itself in the controls stack, the same way on every platform. Neither mpv nor hls.js ever sees these tracks: the selection lives in `MediaPlayerHandler.bitmapSubtitle` (setting it turns the player's own subtitle off; `switchSubtitleTrack` clears it), candidates come from the server's stream rows (`BitmapSubtitleTrack.of`, codecs the server has a parser for — not DVB). Offline, the index file in the download dir *is* the record that a track was mirrored (no manifest field). Keep the geometry (`canvasRectFor`, `clampInto`, `destinationFor`) and cue lookup pure — they are what the unit tests cover; the overlay widget itself only wires position, sheets and paint.
- **Downloads / offline** (`lib/utils/download/`) — Client-only, no server endpoints: `HlsDownloader` mirrors a media file's HLS tree (master + chosen variant/audio playlists + every segment, `?token=` stripped, server file names kept) into `<app support>/downloads/<server-slug>/<mediaFileId>/`, in playlist order with backoff because the server generates segments lazily (a GET blocks ≤60 s). `DownloadStore` keeps a JSON manifest per server; each `DownloadEntry` stores the JSON of a `Fragment$fragmentPlayQueue$playQueueItems` as its offline snapshot, so `LocalPlayQueue.build` rebuilds a queue with `fromJson` and every queue consumer works unchanged. `DownloadService` (singleton, `ensureStarted` in `main.dart`) runs the queue and answers `localMasterFor` synchronously for `MediaPlayerHandler._resolveMediaUrl`, the single place the player picks local-vs-server; `_restampToken`/subtitle side-loading short-circuit on `isLocalMediaUrl`. Queues with a `local:` id (`isLocalQueue`) have no client: progress goes to `OfflineProgressStore` and `OfflineSyncService.trySync` replays it as one `createPlayQueue` + `updateProgress` per item when the shell connects. The music cache (`PlayHistoryStore` records tracks after 30 s/50 % played; `planMusicCache` is a pure planner; `MusicCacheService` evicts non-pinned entries) never touches pinned (manual) downloads. Episodes sharing one media file (`EpisodeParts.bounds`) share its directory — `remove` only deletes it with the last entry, a sibling adopts the first one's result. Epub/CBZ/PDF files are `DownloadKind.book` entries (no queue item): `EpubDownloader` mirrors the manifest resources the reader uses (no CSS/fonts; audio+SMIL only for a read-aloud edition), `ComicDownloader` the pages or the whole pdf; `EpubResourceClient.localDir`, `LocalCbzPageSource` and `PdfPageSource.openFile` read them, reached through `OfflineReaderRoute`/`OfflineComicReaderRoute` on the root router. Reading positions the server rejects go to `ReadingProgressOutbox` (replayed by `OfflineSyncService`, and used as the resume position while offline). Readers never *wait* for the store (`localReadingDir` returns null until `ensureStarted` resolved the root — `path_provider` never completes under `flutter test`). On Android a `dataSync` foreground service (`DownloadForegroundService`, flutter_foreground_task, no task isolate) pins the process while downloads run; `DownloadForegroundController` derives start/update/stop from the service notifiers. iOS has no equivalent — BGTaskScheduler grants ~30 s per ~15 min, useless for an HLS tree — so `DownloadWakelock` reuses the same controller to hold the screen awake instead, downloads only progress while the app is open, and `DownloadsPage` says so. That wakelock goes through `ScreenWakelock`, which reference-counts `WakelockPlus` because the epub and comic readers hold the same global flag. The Downloads pages live on the root router (`/downloads/:serverName`) so they render without the server shell. `PodcastPage`'s server-side `downloadPodcastEpisode` is worded "fetch to server" to keep `download` for the device.
- **Photos** (`lib/utils/photos/`, `lib/components/photos/`; full write-up in `doc/architecture/en/08-photos.md`) — a PHOTO library is **personal** (per-user ownership is enforced by the server) and replaces the whole browse body of `ShowHomePage` with `PhotoLibraryView` (timeline / albums / folders / places). `PhotoService` fetches everything **`noCache`** on purpose — a timeline month is thousands of rows that must not go into the normalized GraphQL cache — and its `revision` notifier is how lists learn of a change elsewhere. The timeline is the server's month buckets plus one month at a time (`PhotoTimelineController`, generation-guarded like `ProgressSync`); every month is a sliver grid with the bucket's count as child count, so the scroll extent is exact up front and `PhotoGridLayout` (pure) can jump to a date. `PhotoBrowser` is that timeline plus selection and actions, reused for folders, albums, places, favourites and the trash; sub-pages are pushed with `pushPhotoPage` (plain routes, not `auto_route`: they carry state a URL cannot rebuild). **`TvFocusable` only handles keys** — `PhotoTile` adds its own `GestureDetector`, and any new tappable tile must too. Thumbnails go through `ArtworkImage` (`ArtworkSizing` recognises `/photo/{id}/thumb`); videos and live-photo clips play on their own `Player` (`PhotoVideoPlayer`), never through `MediaPlayerHandler`. Uploads: `PhotoUploadApi` (`/photo-upload`, SHA-256-keyed, resumable; bearer token, or a per-device **backup token** in the query for background runs). Phone backup (Android/iOS only, `PhotoBackupService.supported`): the pure `PhotoBackupEngine` over a `DevicePhotoLibrary` (photo_manager behind an interface; fake it in tests) and a `PhotoBackupIndex`; `photoBackupDispatcher` is the `workmanager` entry point (WorkManager periodic on Android, a BGProcessingTask on iOS — the identifier `app.ister.player.photoBackup` must match `Info.plist` and `AppDelegate`). "Free up space" deletes only what the server's `verify` confirms at that moment; never trust the local index for it. `PhotoOfflineStore` keeps previews offline with its own small manifest (not `DownloadEntry`s). Widget tests use `FakePhotoService` (`test/photos/photo_fakes.dart`) with photos that have `hasPreview: false`, so nothing fetches an image.
- **Admin upload** (`lib/utils/upload/`, `lib/pages/AdminUploadPage.dart`) — `UploadApi` + `UploadRunner` move one picked folder per session (bearer token, chunked, resumable); `UploadResumeStore` is the one remembered upload per server (v2 JSON: session + folder path, or a game batch). For GAME libraries on desktop, `lib/utils/upload/games/` scans this computer (`GameSourceScanner` over a `FileSystemView` — pure, in-memory fake in tests — mirroring the server's `{platform}/{Title (year)}` grammar: platform folders from `gamePlatforms`, PS3 by `PARAM.SFO`, Steam from `SteamLibraryLocator` + `.acf`), `GameUploadCandidatesPage` lists the candidates with "already in the library" from `GameLibraryIndex`, and `GameUploadBatch` uploads the ticked ones sequentially (one session per game; 400 "Nothing to upload" = skipped, 429 = wait). Trees (PS3/Steam) are listed only when ticked (`GameSourceMaterialiser`, `Isolate.run`); inject a `listTree` in widget tests, real I/O never completes there. The found-probe counts attempts, not wall-clock time, because `DateTime.now()` ignores the test's fake clock.
- **Games** (`lib/utils/games/`, `lib/pages/GamePage.dart`, `lib/pages/GameSettingsPage.dart`, `lib/components/games/`) — GAME libraries are browsed everywhere, but installing and playing is **desktop only** (`kGamesSupported`: Linux/Windows, not web). `GameLibraryService` (singleton, `ensureStarted` in `main.dart`) runs the install **queue**: one game at a time (three files in parallel) from the server's `GET /game/{id}/manifest` + per-file downloads (`DownloadHttp.getToFile(resume: true, onProgress:)` — HTTP Range resume for multi-GB files, per-chunk bytes so one big file shows movement), unpacks zip/tar with `archive`. Statuses (`GameInstallStatus`: queued/downloading/paused/extracting/installed/failed/cancelled/updateAvailable) live in `<gamesRoot>/<server-slug>/installs.json` (`GameInstallStore`) and only move through the pure `GameInstallStateMachine`; an app restart re-queues what was running, paused/failed/cancelled wait for the user; `InstallProgressTracker` + `Throughput` give speed/ETA; `revision` is what the Downloads page's `GameInstallsSection` rebuilds on. The server's manifest is kept as `<gameDir>/manifest.json`, `checkForUpdate` compares `Game.version` with `installedVersion`, and `update` fetches only the `ManifestDiff`. The play loop: `prepare` (pull the server's save head, or surface a `SaveConflict` with both sides) → `launch` (`GameLaunchers` builds a `LaunchPlan` per form: RetroArch `-L <core> <rom> --appendconfig` with the saves pointed at the game's folder, RPCS3 `--no-gui <EBOOT.BIN>`, native exe/sh, Steam `steam://rungameid/<appid>` after restoring the tree + `appmanifest` into a Steam library) → after exit push the saves (`SaveSyncService`, zip per session, `baseVersion` → 409 handling), read achievements (`Ps3TrophyReader` from RPCS3's trophy folder, `SteamAchievementReader` from Steam's binary KeyValues stats cache) and `recordGamePlayed`; `phaseOf` drives the step row, the session is persisted on the install (`sessionStartedAt`) so a restart can still finish or discard it, and a session whose server steps failed stays open for "retry sync". Widget tests use `GameInstallStore(root, true)` (in-memory): real file I/O never completes under `testWidgets`' fake clock. `GameProcessRunner` rewrites every command to `flatpak-spawn --host` inside the Flatpak (manifest: `--talk-name=org.freedesktop.Flatpak`, `--filesystem=~/Games:create`), and games default to `~/Games/Ister` so the emulator Flatpaks can read them. Emulator detection (`EmulatorRegistry`: PATH → Flatpak id → Windows install dirs) and per-kind overrides live in `GameSettings` (SharedPreferences, device-local). Save locations for PC/Steam games come from the server (`Game.savePaths`, Ludusavi placeholders) and are expanded by `SavePathResolver` (Proton prefixes on Linux, `<storeUserId>` from `loginusers.vdf`); the zip layout is `<slot index>/<relative>` so a snapshot restores on another machine (`SaveSnapshot`). Steam sessions cannot be awaited (`steam://` hands off to the client): `SteamRunningProbe` polls for the game (Linux: `pgrep` on `reaper SteamLaunch AppId=<id>`, via the host in the Flatpak; Windows: `HKCU\Software\Valve\Steam\Apps\<id>\Running`) and the session wraps itself up once the game was seen running and is gone; "I finished playing" stays as the fallback when Steam cannot be asked. A game Steam/RPCS3 already has here is adopted (`LocalGameCopyFinder` → `adopt`: `installed` with `adoptedFrom`, absolute `entryPath` for PS3, Ister owns only `dir`; `uninstall` = forget, an update clears `adoptedFrom`). In widget tests inject `forTest(localCopies:)` — the real finder and `adopt`'s `tmpDir.create` touch the disk.
- **Admin artwork** (`lib/pages/ArtworkPickerPage.dart`, `lib/utils/artwork/`, `lib/components/video_controls/ArtworkMenuButton.dart`) — admins pick an item's cover/background: a stored image, a TMDB alternative (`imageCandidates.remote`), a frame of the item's video (`selectVideoFrame`, server-side ffmpeg; the mutation wants the **file's** timeline, which is what mpv reports — the controls only display the episode offset) or an upload (`ArtworkAdminApi`, the one REST call: `POST /artwork/upload`, bearer token). The choice is the server's `Image.selected` flag: `ImageUtil.getImageByType` honours it before the local-first/lowest-id rule, and a metadata refresh keeps it. `fragmentImages` selects `selected`/`sourceUri`, so this build needs a server with the artwork API (release the server first). Pages open the picker through `ChangeArtworkMenuItem`/`openArtworkPicker` (`ArtworkNavigation.dart`) behind their `_showAdminActions` flag, and refetch on return — the normalized cache does not see a flipped `selected` as a changed parent.
- `AppMessenger` — `showAppSnackBar` for context-less singletons (e.g. `MediaPlayerHandler`); a no-op when no messenger is mounted, so it's safe during headless audio-service startup.

**GraphQL** (`lib/graphql/`) — `.graphql` source files + auto-generated `.graphql.dart` counterparts. `build_runner` + `graphql_codegen` produces typed classes: `Query$name`, `Mutation$name`, `Fragment$name`. The schema is at `lib/graphql/schema.graphql`. Do not edit `*.graphql.dart` (or `*.gr.dart`) files manually. Many schema fields are nullable (`durationInMilliseconds`, `show`, `episodes`, media file lists) — guard them; a media file that hasn't been analyzed yet has no duration.

**DTOs** (`lib/dto/`) — `IsterMediaItem` (wraps episode/movie/track), `MediaItemId` (encodes `serverName;type;id` into the audio_service `MediaItem.id` string), `IsterMediaService` (media lookups for the audio-service browse tree).

### Key Patterns

- **Multi-server:** All service calls require a server identifier; services keep per-server maps. The playing media can belong to a *different* server than the one being browsed — when navigating from playback UI (e.g. mini player → album), resolve the server from the handler/`MediaItemId`, not the current route.
- **Reactive state:** Playback state flows via `audio_service` `BehaviorSubject` streams. UI components `listen()` in `initState` and cancel in `dispose`; prefer `positionSecondsStream` over the raw position stream to avoid per-frame rebuilds.
- **GraphQL widgets:** Pages use `Query(options: ..., builder: ...)` from `graphql_flutter`; raw `graphQLClient.query(...)` is used inside services. Paged lists (`PagedContentView`, `TvShowSlide`, `TvShowScroll`) store items **per page** in a `Map<int, List<T>>` and parse each result emission exactly once by comparing `result.timestamp` — do not reintroduce a boolean "initialized" latch, it pins the UI to the first cached result and breaks pull-to-refresh with `FetchPolicy.cacheAndNetwork`.
- **Player overlays:** `MusicPlayerRoute` and `RemoteControlRoute` (party mode) are pushed on the root router as transparent routes; both render the shared `PlayerView` (`lib/components/PlayerView.dart`) — slide-up/drag-dismiss, portrait/landscape layouts, accent colour, queue tabs — through a `PlayerViewController` adapter (local `MediaPlayerHandler` vs. remote session subscriptions). `PlayerView.activeBackHandler` coordinates with `_MusicPlayerAwareDelegate.popRoute` in `AppRouter.dart` so the back button plays the dismiss animation instead of popping instantly; `MediaPlayerHandler.musicPlayerOpen` guards against double-pushing the music player.
- **Background audio (Android):** `audio_service` provides notification controls and `MediaSession` integration; the foreground service stays alive while paused (`androidStopForegroundOnPause: false`) and audio focus is held across track gaps — Android 16 blocks re-acquiring either from the background. mpv gets reconnect/network-timeout options for backgrounded HLS.
- **OS media controls per desktop:** `audio_service` itself only implements Android/iOS/macOS. Linux gets MPRIS from `audio_service_mpris` and Windows gets SMTC from `audio_service_win` — both are separate packages that replace `AudioServicePlatform.instance` when they register, so `MediaPlayerHandler` and `AudioService.init` stay platform-agnostic. Drop either dependency and that platform silently falls back to `NoOpAudioService`: playback keeps working, media keys stop.
- **Code generation:** Two generators run together — `graphql_codegen` (GraphQL types) and `auto_route_generator` (routing). Always run `build_runner build` after changing `.graphql` files, adding `@RoutePage()` to a new page, or modifying `AppRouter.dart`.
- **Surround pass-through** (`lib/utils/playback/AudioPassthrough.dart`, Linux only, a per-device switch on the playback settings page, off by default): `AudioPassthroughController` sets mpv's `audio-spdif` so Dolby/DTS goes undecoded to a receiver. Three things there are measured, not guessed. (1) The flatpak's FFmpeg needs `--enable-muxer=spdif` next to `--disable-muxers`, or mpv waits for sound that never comes. (2) While passing through `ao` is pinned to **`pulse`**, not `pipewire`: the PulseAudio protocol refuses a format the output is not set up for, mpv's own PipeWire output opens the stream anyway and then reloads it forever ("no target node available") with the clock running free. (3) mpv reports a refusal only as the verbose log line `Falling back to PCM output.` and then stays silent until `audio-spdif` is set again — so the log level is raised to `v` while passing through (`mpv_log_level_io.dart`, the one FFI call, behind a conditional import; the handler's log listener drops everything below `warn`), and the controller sets the formats again without the refused one (DTS-HD first retried as `dts`). Only `audio-spdif` is rewritten then: writing `ao` too restarts the sound with the old formats and yields a second refusal. Muting (volume 0), a rate other than 1.0 and listen-along decode for as long as they last; `audioPassedThrough` (from `audio-out-params/format`) disables the volume sliders. With transcode on, the master URL gets `copyAudio=true`. To try it without a receiver: any AC-3 file must fall back and play at normal speed.
- **mpv picture settings per platform** (`lib/utils/playback/MpvSetup.dart`): media_kit configures every player for the weakest device (bilinear scaling, no dither) and renders at the video's own size, leaving the scaling to a Flutter texture. On the desktops `mpvVideoQualityOptions` puts mpv's own defaults back, and on Linux `fitVideoOutputToWidget` (the fork's `VideoControllerConfiguration.fitOutputToWidget`) renders at the widget's size so those scalers are what the user sees. `framedrop=decoder+vo` is Android-only: on a desktop it turns a late frame into a visible skip. To judge smoothness, run with `MEDIA_KIT_VIDEO_STATS=1` (frames rendered/shown/replaced per 5 s, printed by the fork's Linux output) — measured on Wayland the texture path loses no frames, so look at the stream (direct play vs. transcode) before the renderer.
- **Artwork sizing:** network artwork goes through `ArtworkImage` (`lib/components/ArtworkImage.dart`), never a bare `CachedNetworkImage` — a lint test in `test/image_cache_key_lint_test.dart` enforces it. It appends `?width=` off `ArtworkSizing.widthBuckets` (mirrored by `WIDTH_BUCKETS` in the server's `FileController`; an older server ignores the parameter and returns the original) and, **on native only**, caps the decode with `memCacheWidth`. Web gets no decode cap on purpose: under its default `HtmlImage` loader `memCacheWidth` is a **silent no-op** (`ui_web.createImageCodecFromUrl` drops the decode callback), and the `HttpGet` loader that would honour one — through `maxWidthDiskCache`, never together with `memCacheWidth`, which trips `ResizeImage`'s `getTargetSize == null` assert — routes images through the cache manager instead of the browser's `<img>` and **left every tile blank in Firefox**. The request-side sizing is what keeps web small. `ArtworkImage.providerFor` is the same thing for callers with no layout to measure (the blurred player backdrop, epub images).
- **Blank tiles on web:** CanvasKit on a GPU builds a *lazy* SkImage holding the `<img>` it decoded from and uploads the texture at paint time; Firefox reclaims the decoded data of a detached `<img>`, and the upload then writes zeros (`WebGL warning: Resource has no data (yet?). Uploading zeros`). Feeding it bytes does not avoid this — without WebCodecs' `ImageDecoder` the engine wraps them in a blob `<img>` (`canvaskit/image.dart`). `ImageCacheConfig` therefore sets `imageCache.maximumSize = 0` on web, so a stale image cannot survive a navigation and be repainted; live (on-screen) images are tracked separately and unaffected. If that ever proves too costly, the real fix is a web `ImageProvider` that decodes through `createImageBitmap` and `ui_web.createImageFromImageBitmap`, which is not `<img>`-backed.
- **Failed queries:** a page or shelf whose query failed renders `QueryErrorView` (`lib/components/QueryErrorView.dart`) with `onRetry: refetch`, never `Text(result.exception.toString())`. It collapses to its one-line form by itself in a short slot (a fixed-height shelf); `QueryErrorView.compact` forces that. Services that swallow a failure into an empty list hide it from the page — `SearchService.searchOrNull` exists so the search page can tell "the server did not answer" from "no results".
- **File names from outside:** anything a server, playlist, epub or archive names (game manifest paths, HLS segment names, bitmap subtitle sheets, save-zip entries) goes through `isSafeRelativePath`/`safeFile` (`lib/utils/download/SafePath.dart`) before it becomes a path on disk. It splits on both `/` and `\\`: a `..\\` segment is harmless on Linux and climbs out on Windows.
- **Artwork placeholders:** every album-cover surface falls back to a music-note placeholder (and uses `errorBuilder` on `CachedNetworkImage`, from the `cached_network_image_ce` fork — `errorWidget` is deprecated there).
- **Android TV:** the same widget tree serves touch and D-pad. Wrap tappable items in `TvFocusable` (it adds the focus node, maps select/enter to `onTap`, and only draws the highlight during directional navigation) rather than branching the layout on `PlatformService.isAndroidTv`.
