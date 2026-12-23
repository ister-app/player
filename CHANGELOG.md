# Changelog

## player v2.24.0

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:2.24.0` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Features

- feat(playback): tell the server when a session is stopped ([`96a0f97`](https://github.com/ister-app/player/commit/96a0f97))

### Run

```sh
docker pull ghcr.io/ister-app/player:2.24.0
```

**Full changelog**: https://github.com/ister-app/player/compare/v2.23.0...v2.24.0

## player v2.23.0

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:2.23.0` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Features

- feat(playback): pass surround sound through to a receiver on Linux ([`6c0de6a`](https://github.com/ister-app/player/commit/6c0de6a))

### Run

```sh
docker pull ghcr.io/ister-app/player:2.23.0
```

**Full changelog**: https://github.com/ister-app/player/compare/v2.22.0...v2.23.0

## player v2.22.0

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:2.22.0` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Features

- feat(player): volume slider in the music player on desktop and web ([`225fb6f`](https://github.com/ister-app/player/commit/225fb6f))
- feat(desktop): keep running behind a tray icon and start at login ([`5ab70b4`](https://github.com/ister-app/player/commit/5ab70b4))
- feat(playback): report the output volume and take it from a remote control ([`65650ab`](https://github.com/ister-app/player/commit/65650ab))

### Fixes

- fix(desktop): repaint a window that comes back from hidden ([`4b8929f`](https://github.com/ister-app/player/commit/4b8929f))
- fix(playback): end the session of a queue that another one replaces ([`6f14f55`](https://github.com/ister-app/player/commit/6f14f55))

### Other

- ci: retire the hang hunt and the second run of the libmpv tests ([`439a30b`](https://github.com/ister-app/player/commit/439a30b))
- ci: give the libmpv unit tests a PipeWire daemon ([`072554e`](https://github.com/ister-app/player/commit/072554e))
- ci: one apt-install action for every Linux job ([`61639aa`](https://github.com/ister-app/player/commit/61639aa))
- test(download): flush the store before a test deletes its temporary root ([`912f7bd`](https://github.com/ister-app/player/commit/912f7bd))
- ci: a hand-started workflow that repeats the libmpv tests until one hangs ([`6a9d2c5`](https://github.com/ister-app/player/commit/6a9d2c5))
- ci(release): do not hold the release for a compile gate that never got a runner ([`8ffbd66`](https://github.com/ister-app/player/commit/8ffbd66))
- ci: cut the release before the platform builds, and retry only infrastructure ([`aebb8ee`](https://github.com/ister-app/player/commit/aebb8ee))
- ci: dump the native stacks when the unit tests hang ([`2d3c698`](https://github.com/ister-app/player/commit/2d3c698))
- ci: run the unit tests without an mpv audio output ([`37f057d`](https://github.com/ister-app/player/commit/37f057d))
- ci(flatpak): update the bundled SDK in the container's writable layer ([`e9efb37`](https://github.com/ister-app/player/commit/e9efb37))
- test(playback): wait for the offline progress write before removing its folder ([`1844789`](https://github.com/ister-app/player/commit/1844789))

### Run

```sh
docker pull ghcr.io/ister-app/player:2.22.0
```

**Full changelog**: https://github.com/ister-app/player/compare/v2.21.0...v2.22.0

## player v2.21.0

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:2.21.0` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Features

- feat(playback): let mpv scale the picture on the desktop, and drop frames at the decoder on Android only ([`436146b`](https://github.com/ister-app/player/commit/436146b))

### Other

- ci(windows): stand in for the unzip the runner no longer has ([`76923b3`](https://github.com/ister-app/player/commit/76923b3))

### Run

```sh
docker pull ghcr.io/ister-app/player:2.21.0
```

**Full changelog**: https://github.com/ister-app/player/compare/v2.20.0...v2.21.0

## player v2.20.0

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:2.20.0` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Features

- feat(playback): recover a seek that never starts playing, and start web playback at the resume position ([`17f884a`](https://github.com/ister-app/player/commit/17f884a))

### Run

```sh
docker pull ghcr.io/ister-app/player:2.20.0
```

**Full changelog**: https://github.com/ister-app/player/compare/v2.19.0...v2.20.0

## player v2.19.0

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:2.19.0` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Features

- feat(photos): photo libraries with a timeline, albums, phone backup and a map ([`19f0c99`](https://github.com/ister-app/player/commit/19f0c99))

### Fixes

- fix(docker): nginx 1.31.9 for the nginx2root CVEs ([`ed9cde0`](https://github.com/ister-app/player/commit/ed9cde0))

### Run

```sh
docker pull ghcr.io/ister-app/player:2.19.0
```

**Full changelog**: https://github.com/ister-app/player/compare/v2.18.1...v2.19.0

## player v2.18.1

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:2.18.1` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Fixes

- fix(upload): show why a file is being retried instead of stalling silently ([`28dc8b2`](https://github.com/ister-app/player/commit/28dc8b2))

### Other

- ci: time out a hanging unit-test step and log each test ([`01087c1`](https://github.com/ister-app/player/commit/01087c1))
- ci: fetch apt packages from the Azure mirror first ([`2039c84`](https://github.com/ister-app/player/commit/2039c84))
- ci: drop the runner-wide apt upgrade from the build job ([`5dd1318`](https://github.com/ister-app/player/commit/5dd1318))

### Run

```sh
docker pull ghcr.io/ister-app/player:2.18.1
```

**Full changelog**: https://github.com/ister-app/player/compare/v2.18.0...v2.18.1

## player v2.18.0

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:2.18.0` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Features

- feat(a11y): rate with the keyboard or a remote; downloads page never spins forever ([`8da992a`](https://github.com/ister-app/player/commit/8da992a))
- feat(ui): a proper error state with retry instead of the raw exception ([`c1dca61`](https://github.com/ister-app/player/commit/c1dca61))
- feat(a11y): label the icon-only buttons ([`a933f35`](https://github.com/ister-app/player/commit/a933f35))

### Fixes

- fix(linux): hardware video rendering under X11 and gamescope too ([`c492ed7`](https://github.com/ister-app/player/commit/c492ed7))
- fix(log): keep ID-token claims and stream tokens out of the app log ([`9532140`](https://github.com/ister-app/player/commit/9532140))
- fix(linux): hardware video rendering again under Flutter 3.50 ([`5945e28`](https://github.com/ister-app/player/commit/5945e28))
- fix(search): a failed search no longer reads as "no results" ([`e721ee8`](https://github.com/ister-app/player/commit/e721ee8))
- fix(security): keep server- and archive-supplied file names inside their folder ([`efdcda5`](https://github.com/ister-app/player/commit/efdcda5))
- fix(ui): podcast paging freeze, stale search results, seek before duration ([`f17ca5d`](https://github.com/ister-app/player/commit/f17ca5d))
- fix(reader): wrong page after a layout change, playback and leaks after closing ([`51af596`](https://github.com/ister-app/player/commit/51af596))
- fix(downloads): stale entry write-back, blocked reading sync, epub cache drift ([`8b9e40f`](https://github.com/ister-app/player/commit/8b9e40f))
- fix(games): make install resume and pause robust ([`da9a4a5`](https://github.com/ister-app/player/commit/da9a4a5))
- fix(upload): keep a resumable upload through a server blip, fix a worker overrun ([`84d9242`](https://github.com/ister-app/player/commit/84d9242))
- fix(games): never overwrite unsynced local saves with the server head ([`9b44d85`](https://github.com/ister-app/player/commit/9b44d85))
- fix(playback): a stop during the play-queue round-trip cancels the start ([`4082847`](https://github.com/ister-app/player/commit/4082847))
- fix(playback): fail the start when the play queue cannot be loaded ([`2601d71`](https://github.com/ister-app/player/commit/2601d71))
- fix(playback): harden follow sync, empty queues, repeat-one and local paths ([`1dd6b6d`](https://github.com/ister-app/player/commit/1dd6b6d))
- fix(games): pick a multi-file game's entry file deterministically ([`cc02600`](https://github.com/ister-app/player/commit/cc02600))
- fix(games): never show 1000 of a unit in a size label ([`0d27962`](https://github.com/ister-app/player/commit/0d27962))
- fix(metadata): prefer titles and descriptions in the UI language ([`c725f06`](https://github.com/ister-app/player/commit/c725f06))

### Other

- docs: note the query error view and the safe-path rule in CLAUDE.md ([`96de5d4`](https://github.com/ister-app/player/commit/96de5d4))
- refactor(metadata): one field lookup instead of five try/catch copies ([`ac626b7`](https://github.com/ister-app/player/commit/ac626b7))
- chore(l10n): drop 24 unused strings and translate the custom filter label ([`1038d94`](https://github.com/ister-app/player/commit/1038d94))

### Run

```sh
docker pull ghcr.io/ister-app/player:2.18.0
```

**Full changelog**: https://github.com/ister-app/player/compare/v2.17.1...v2.18.0

## player v2.17.1

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:2.17.1` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Fixes

- fix(docker): apk upgrade on top of nginx-unprivileged ([`8946ada`](https://github.com/ister-app/player/commit/8946ada))

### Other

- ci(e2e): diagnose stalled segment detection and keep the full pod logs ([`866b7a3`](https://github.com/ister-app/player/commit/866b7a3))

### Run

```sh
docker pull ghcr.io/ister-app/player:2.17.1
```

**Full changelog**: https://github.com/ister-app/player/compare/v2.17.0...v2.17.1

## player v2.17.0

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:2.17.0` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Features

- feat(games): wrap up Steam sessions when the game exits ([`fedf0d4`](https://github.com/ister-app/player/commit/fedf0d4))
- feat(upload): offer to continue an interrupted upload from the server home ([`d0256c9`](https://github.com/ister-app/player/commit/d0256c9))

### Fixes

- fix(games): fetch Steam achievement icons from the CDN ([`99e7512`](https://github.com/ister-app/player/commit/99e7512))

### Other

- test(games): never start Steam from the session-watch tests ([`1c9518d`](https://github.com/ister-app/player/commit/1c9518d))
- perf(upload): stream chunks from a background isolate ([`a3163c1`](https://github.com/ister-app/player/commit/a3163c1))

### Run

```sh
docker pull ghcr.io/ister-app/player:2.17.0
```

**Full changelog**: https://github.com/ister-app/player/compare/v2.16.0...v2.17.0

## player v2.16.0

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:2.16.0` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Features

- feat(nowplaying): show games being played and books being read as sessions ([`46c81fa`](https://github.com/ister-app/player/commit/46c81fa))
- feat(artwork): admin picker for covers and backgrounds, frame grab while watching ([`d208833`](https://github.com/ister-app/player/commit/d208833))
- feat(music): show the release year on an artist's own albums ([`c8b10c7`](https://github.com/ister-app/player/commit/c8b10c7))
- feat(games): vouch for a complete achievement set so the server can drop stale ones ([`9091398`](https://github.com/ister-app/player/commit/9091398))
- feat(games): adopt a Steam or RPCS3 copy that is already on this computer ([`ebbff81`](https://github.com/ister-app/player/commit/ebbff81))
- feat(upload): find the games on this computer and upload the ticked ones as one batch ([`247bc5b`](https://github.com/ister-app/player/commit/247bc5b))

### Fixes

- fix(games): find PS3 saves by the save folder's own title, not only the title id ([`7dc8b89`](https://github.com/ister-app/player/commit/7dc8b89))
- fix(artwork): resolve the router before the overflow menu closes ([`ed6c6ed`](https://github.com/ister-app/player/commit/ed6c6ed))
- fix(games): re-send trophy icons when a set reuses another set's ids ([`01a5a46`](https://github.com/ister-app/player/commit/01a5a46))
- fix(games): credit a PS3 game only with its own trophy set ([`58b6736`](https://github.com/ister-app/player/commit/58b6736))
- fix: survive a slow server after a game session and a game's ICON artwork ([`5f8fcd2`](https://github.com/ister-app/player/commit/5f8fcd2))
- fix(upload): one Steam library per path, RPCS3's own games, and the platform as a filter ([`1306129`](https://github.com/ister-app/player/commit/1306129))

### Other

- perf(upload): complete files in the background while the next one streams ([`4c715bd`](https://github.com/ister-app/player/commit/4c715bd))
- test(artwork): mock the media_kit_video channel in the controls button test ([`8915c0b`](https://github.com/ister-app/player/commit/8915c0b))
- ci(e2e): pin the 5.5.1-snapshot server line for the artwork schema ([`597b5cf`](https://github.com/ister-app/player/commit/597b5cf))

### Run

```sh
docker pull ghcr.io/ister-app/player:2.16.0
```

**Full changelog**: https://github.com/ister-app/player/compare/v2.15.0...v2.16.0

## player v2.15.0

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:2.15.0` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Features

- feat(upload): guide game uploads — platform picker, Title (year) folder, marker verdicts and a library look-up ([`5f0b705`](https://github.com/ister-app/player/commit/5f0b705))
- feat(games): install queue with live progress, resume after restart, update detection and a transparent play loop ([`a51881a`](https://github.com/ister-app/player/commit/a51881a))
- feat(games): game libraries with desktop install, launch, save sync and achievements ([`2afe158`](https://github.com/ister-app/player/commit/2afe158))

### Fixes

- fix(games): satisfy the strict analyzer in the game services ([`4a78280`](https://github.com/ister-app/player/commit/4a78280))

### Other

- ci(e2e): pin the 5.3.1-snapshot server line for the game schema ([`36a88d8`](https://github.com/ister-app/player/commit/36a88d8))

### Run

```sh
docker pull ghcr.io/ister-app/player:2.15.0
```

**Full changelog**: https://github.com/ister-app/player/compare/v2.14.1...v2.15.0

## player v2.14.1

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:2.14.1` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Fixes

- fix(player): auto-skip preference read no longer swallows a typed catchError ([`fac5c5d`](https://github.com/ister-app/player/commit/fac5c5d))

### Other

- refactor(player): one per-kind opener, one queue-start prologue, one follow guard ([`f1bcc55`](https://github.com/ister-app/player/commit/f1bcc55))
- refactor(player): extract the follow-session machinery into FollowSession ([`73facd0`](https://github.com/ister-app/player/commit/73facd0))
- refactor(player): extract the stall watchdog into playback/StallWatchdog.dart ([`2d7a946`](https://github.com/ister-app/player/commit/2d7a946))
- refactor(player): extract track selection, external subtitles and crop into TrackPreferences ([`86e9814`](https://github.com/ister-app/player/commit/86e9814))
- refactor(player): extract progress sync, heartbeat and play history into ProgressSync ([`4ef00a8`](https://github.com/ister-app/player/commit/4ef00a8))
- refactor(player): extract the Android Auto browser behind a PlaybackCore seam ([`bb6fe3f`](https://github.com/ister-app/player/commit/bb6fe3f))
- refactor(player): one MediaItem builder for every queue start ([`7a7d9db`](https://github.com/ister-app/player/commit/7a7d9db))
- refactor(player): extract the mpv process setup into playback/MpvSetup.dart ([`8ea5517`](https://github.com/ister-app/player/commit/8ea5517))
- refactor(ui): migrate to material_ui and cupertino_ui, unpin auto_route ([`804f9cb`](https://github.com/ister-app/player/commit/804f9cb))
- ci: gate on flutter analyze ([`2fba9f8`](https://github.com/ister-app/player/commit/2fba9f8))
- refactor: resolve the remaining analyzer findings ([`e6ea0b8`](https://github.com/ister-app/player/commit/e6ea0b8))
- build(analyzer): exclude generated code and declare directly imported dev packages ([`2b6d7de`](https://github.com/ister-app/player/commit/2b6d7de))

### Run

```sh
docker pull ghcr.io/ister-app/player:2.14.1
```

**Full changelog**: https://github.com/ister-app/player/compare/v2.14.0...v2.14.1

## player v2.14.0

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:2.14.0` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Features

- feat(upload): speed, time left and elapsed on the upload page ([`010aab6`](https://github.com/ister-app/player/commit/010aab6))
- feat(music): suggest what to play next when an album, audiobook or podcast ends ([`f286a3c`](https://github.com/ister-app/player/commit/f286a3c))
- feat(music): ended state in the player and the mini player ([`fde9db3`](https://github.com/ister-app/player/commit/fde9db3))
- feat(video): end screen with watch again and related shows ([`276613a`](https://github.com/ister-app/player/commit/276613a))
- feat(player): keep a queue-ended snapshot instead of tearing the surfaces down ([`0ed0acc`](https://github.com/ister-app/player/commit/0ed0acc))

### Fixes

- fix(auth): stop getToken hanging forever in the minute before token expiry ([`56198b8`](https://github.com/ister-app/player/commit/56198b8))
- fix(player): let play with nothing loaded restore the last queue after a stop ([`615f17d`](https://github.com/ister-app/player/commit/615f17d))
- fix(player): reload a growing queue before calling its last item the end ([`f2adbb7`](https://github.com/ister-app/player/commit/f2adbb7))

### Other

- refactor(player): share the STOP publish between stopPlayback and the queue end ([`eb37642`](https://github.com/ister-app/player/commit/eb37642))
- build: refresh dependencies (flutter 3.47.7, oidc 5, dbus 0.8, fork re-pins) ([`46bf375`](https://github.com/ister-app/player/commit/46bf375))

### Run

```sh
docker pull ghcr.io/ister-app/player:2.14.0
```

**Full changelog**: https://github.com/ister-app/player/compare/v2.13.0...v2.14.0

## player v2.13.0

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:2.13.0` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Features

- feat(player): count down to the next episode and let the controls call a skip off ([`37d27fc`](https://github.com/ister-app/player/commit/37d27fc))
- feat(logging): record playback transport and mpv warnings in the exported log ([`a4e05db`](https://github.com/ister-app/player/commit/a4e05db))

### Other

- ci: run a PipeWire daemon next to PulseAudio in the headless e2e and docs runs ([`21a6083`](https://github.com/ister-app/player/commit/21a6083))
- ci: pin mpv's audio output to pulse for the headless e2e and docs runs ([`9ffbd7d`](https://github.com/ister-app/player/commit/9ffbd7d))
- ci: move the Linux jobs to ubuntu-26.04 ahead of the ubuntu-latest migration ([`77d70d1`](https://github.com/ister-app/player/commit/77d70d1))
- build: pin Flutter 3.47.6 and refresh dependencies ([`032128e`](https://github.com/ister-app/player/commit/032128e))

### Run

```sh
docker pull ghcr.io/ister-app/player:2.13.0
```

**Full changelog**: https://github.com/ister-app/player/compare/v2.12.1...v2.13.0

## player v2.12.1

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:2.12.1` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Fixes

- fix(auth): sign out dead sessions and show a no-access state ([`5671699`](https://github.com/ister-app/player/commit/5671699))

### Run

```sh
docker pull ghcr.io/ister-app/player:2.12.1
```

**Full changelog**: https://github.com/ister-app/player/compare/v2.12.0...v2.12.1

## player v2.12.0

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:2.12.0` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Features

- feat(player): name every artist credited on a track, not just the primary ([`ce214a1`](https://github.com/ister-app/player/commit/ce214a1))
- feat(player): make search its own main tab with a library filter ([`92b3a43`](https://github.com/ister-app/player/commit/92b3a43))

### Fixes

- fix(docs): capture the tour by window title with a timeout ([`04077d1`](https://github.com/ister-app/player/commit/04077d1))
- fix(ios): keep publishing playback state when the audio session refuses ([`dbd8ddc`](https://github.com/ister-app/player/commit/dbd8ddc))
- fix(ios): let audio_session own the audio session so now playing shows ([`eb23c12`](https://github.com/ister-app/player/commit/eb23c12))
- fix(linux): announce app.ister.Player as the Wayland app_id ([`2b02848`](https://github.com/ister-app/player/commit/2b02848))
- fix(player): mute web playback when the audio track is set to none ([`d5a2ec7`](https://github.com/ister-app/player/commit/d5a2ec7))
- fix(player): keep "no audio" off and label it as such ([`77b70b4`](https://github.com/ister-app/player/commit/77b70b4))
- fix(player): keep a tab tapped before the server's tabs have mounted ([`e12fc23`](https://github.com/ister-app/player/commit/e12fc23))

### Other

- build(docker): bump nginx-unprivileged to 1.31.6-alpine ([`98e6edf`](https://github.com/ister-app/player/commit/98e6edf))
- ci(flatpak): build in the freedesktop-26.08 container ([`4f11b23`](https://github.com/ister-app/player/commit/4f11b23))
- ci(docs): tail the tour trace live and give the tour its own deadline ([`82dc00b`](https://github.com/ister-app/player/commit/82dc00b))
- test(downloads): let a run finish persisting before tearDown deletes its root ([`1a8c4cd`](https://github.com/ister-app/player/commit/1a8c4cd))

### Run

```sh
docker pull ghcr.io/ister-app/player:2.12.0
```

**Full changelog**: https://github.com/ister-app/player/compare/v2.11.0...v2.12.0

## player v2.11.0

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:2.11.0` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Features

- feat(player): tidy the movie page on a wide window ([`4207870`](https://github.com/ister-app/player/commit/4207870))
- feat(player): show how long an episode runs in the season list ([`76977ae`](https://github.com/ister-app/player/commit/76977ae))
- feat(player): choose version, audio and subtitles from a bottom sheet ([`c886ceb`](https://github.com/ister-app/player/commit/c886ceb))
- feat(player): pick the default video version by bitrate, not by pixels ([`d1398c9`](https://github.com/ister-app/player/commit/d1398c9))

### Fixes

- fix(player): open the playback history sheet from the bottom of the window ([`9852197`](https://github.com/ister-app/player/commit/9852197))

### Run

```sh
docker pull ghcr.io/ister-app/player:2.11.0
```

**Full changelog**: https://github.com/ister-app/player/compare/v2.10.0...v2.11.0

## player v2.10.0

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:2.10.0` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Features

- feat(player): share the playing version with the server, followers and other devices ([`1917603`](https://github.com/ister-app/player/commit/1917603))
- feat(player): pick and switch between versions of a video ([`2a7913f`](https://github.com/ister-app/player/commit/2a7913f))
- feat(status): mark read-only disks on the node page ([`649b9e9`](https://github.com/ister-app/player/commit/649b9e9))
- feat(upload): native folder source for android and ios ([`3863b2e`](https://github.com/ister-app/player/commit/3863b2e))
- feat(upload): admin upload page ([`a95ebf1`](https://github.com/ister-app/player/commit/a95ebf1))
- feat(upload): upload client, folder sources and transfer runner ([`c824b7e`](https://github.com/ister-app/player/commit/c824b7e))
- feat(player): undo for removing a queue entry ([`3826b55`](https://github.com/ister-app/player/commit/3826b55))
- feat(player): hide the mouse cursor with the video controls ([`db9bbeb`](https://github.com/ister-app/player/commit/db9bbeb))
- feat(player): show the loading step and a retryable failure on the video surface ([`0377245`](https://github.com/ister-app/player/commit/0377245))
- feat(player): show Blu-ray and DVD picture subtitles ([`8248cff`](https://github.com/ister-app/player/commit/8248cff))

### Fixes

- fix(web): keep the video visible when the next episode starts in fullscreen ([`8340c2a`](https://github.com/ister-app/player/commit/8340c2a))
- fix(player): tell same-named audio tracks apart and keep the chosen one across a re-open ([`fc95e79`](https://github.com/ister-app/player/commit/fc95e79))
- fix: drop the media notification when playback stops ([`971942d`](https://github.com/ister-app/player/commit/971942d))
- fix(web): stop playback for real in the browser ([`04ae253`](https://github.com/ister-app/player/commit/04ae253))

### Other

- ci(release): resolve a snapshot server pin by commit, not by version number ([`19380b7`](https://github.com/ister-app/player/commit/19380b7))
- test(e2e): a movie with two versions — default, switch and the server's record ([`7b0f3cb`](https://github.com/ister-app/player/commit/7b0f3cb))
- docs: admin upload (en+nl) ([`9e8637a`](https://github.com/ister-app/player/commit/9e8637a))
- perf(web): let the browser cache artwork across page loads ([`2ca43b2`](https://github.com/ister-app/player/commit/2ca43b2))
- build(flatpak): move to the 26.08 freedesktop runtime ([`9b609dc`](https://github.com/ister-app/player/commit/9b609dc))
- build(flatpak): refresh the bundled module versions ([`e46f553`](https://github.com/ister-app/player/commit/e46f553))
- build: pin Flutter 3.47.5 and refresh dependencies ([`0d3d54f`](https://github.com/ister-app/player/commit/0d3d54f))

### Run

```sh
docker pull ghcr.io/ister-app/player:2.10.0
```

**Full changelog**: https://github.com/ister-app/player/compare/v2.9.0...v2.10.0

## player v2.9.0

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:2.9.0` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Features

- feat: stream every directory from Directory.servingNode ([`8c1c185`](https://github.com/ister-app/player/commit/8c1c185))

### Other

- build: upgrade dependencies and pin the e2e at chart v1.2.2 / server 4.0.0 ([`47a0679`](https://github.com/ister-app/player/commit/47a0679))
- ci: run the e2e against server 3.5.3-snapshot (Directory.servingNode) ([`9a0e359`](https://github.com/ister-app/player/commit/9a0e359))

### Run

```sh
docker pull ghcr.io/ister-app/player:2.9.0
```

**Full changelog**: https://github.com/ister-app/player/compare/v2.8.1...v2.9.0

## player v2.8.1

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:2.8.1` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Other

- build: bump Flutter to 3.47.4 and upgrade dependencies ([`fb11282`](https://github.com/ister-app/player/commit/fb11282))

### Run

```sh
docker pull ghcr.io/ister-app/player:2.8.1
```

**Full changelog**: https://github.com/ister-app/player/compare/v2.8.0...v2.8.1

## player v2.8.0

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:2.8.0` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Features

- feat(server-status): group activity by what it belongs to and add a node page ([`f4716fb`](https://github.com/ister-app/player/commit/f4716fb))
- feat(web): dual-stack listen, COOP/COEP toggle and a text/plain discovery document ([`a9f742f`](https://github.com/ister-app/player/commit/a9f742f))

### Fixes

- fix(web): keep the video playing across fullscreen and page navigation ([`aa5fac3`](https://github.com/ister-app/player/commit/aa5fac3))

### Other

- ci(e2e): pin the server at 3.5.1, which can transcode again ([`cf274f4`](https://github.com/ister-app/player/commit/cf274f4))

### Run

```sh
docker pull ghcr.io/ister-app/player:2.8.0
```

**Full changelog**: https://github.com/ister-app/player/compare/v2.7.1...v2.8.0

## player v2.7.1

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:2.7.1` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Fixes

- fix(playback): keep mpv's decoder probe and disk-cache noise out of the load watchdog ([`6183b3e`](https://github.com/ister-app/player/commit/6183b3e))
- fix(subtitles): pick the preferred language after every side-loaded SRT is in ([`d20339c`](https://github.com/ister-app/player/commit/d20339c))
- fix(ios): pin the media-kit fork with libmpv built against mbedtls 3.6.7 ([`09de137`](https://github.com/ister-app/player/commit/09de137))
- fix(artwork): stop tiles blinking grey after a GraphQL rebroadcast ([`2cfb63a`](https://github.com/ister-app/player/commit/2cfb63a))
- fix(playback): stop the crash when mpv wakes a client from a dead isolate ([`50451c6`](https://github.com/ister-app/player/commit/50451c6))

### Run

```sh
docker pull ghcr.io/ister-app/player:2.7.1
```

**Full changelog**: https://github.com/ister-app/player/compare/v2.7.0...v2.7.1

## player v2.7.0

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:2.7.0` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Features

- feat(artist): play and shuffle every track of an artist ([`bf255ea`](https://github.com/ister-app/player/commit/bf255ea))
- feat(settings): default to direct play without transcoding ([`f7ff1d7`](https://github.com/ister-app/player/commit/f7ff1d7))
- feat(cache): persist the GraphQL cache across restarts ([`4591a92`](https://github.com/ister-app/player/commit/4591a92))
- feat(shows): keep the only season of a show expanded ([`51e6329`](https://github.com/ister-app/player/commit/51e6329))
- feat(images): add ArtworkSizing and the ArtworkImage widget ([`a82cdc9`](https://github.com/ister-app/player/commit/a82cdc9))

### Fixes

- fix(e2e): report a failing integration test instead of hanging on it ([`6966826`](https://github.com/ister-app/player/commit/6966826))
- fix(comic): keep the loading placeholders where the pages land ([`6ccd38c`](https://github.com/ister-app/player/commit/6ccd38c))
- fix(comic): show a page skeleton instead of a black screen while loading ([`12f0a98`](https://github.com/ister-app/player/commit/12f0a98))
- fix(album): stop the play button flashing before the accent is known ([`c244de5`](https://github.com/ister-app/player/commit/c244de5))
- fix(player): let a half-dismissed player be dragged back up ([`5df302b`](https://github.com/ister-app/player/commit/5df302b))
- fix(player): stop the landscape controls running into the bottom bar ([`9081036`](https://github.com/ister-app/player/commit/9081036))
- fix(images): do not repaint web artwork from a cached, stale texture source ([`54fc4a0`](https://github.com/ister-app/player/commit/54fc4a0))
- fix(images): stop routing web artwork through the cache manager ([`c8a7d3f`](https://github.com/ister-app/player/commit/c8a7d3f))
- fix(ci): put the TestFlight exemption on the iOS step, not the macOS one ([`0acaeab`](https://github.com/ister-app/player/commit/0acaeab))
- fix(ci): embed the iOS entitlements before exporting the archive ([`b6d29a0`](https://github.com/ister-app/player/commit/b6d29a0))

### Other

- ci(release): a broken iOS build now blocks the release ([`131ef07`](https://github.com/ister-app/player/commit/131ef07))
- ci(ios): probe round 2 — hand-signed archive vs cloud-signed archive ([`e2c1c9d`](https://github.com/ister-app/player/commit/e2c1c9d))
- ci(ios): add a temporary probe for the entitlement signing path ([`5daf985`](https://github.com/ister-app/player/commit/5daf985))
- docs: record the artwork sizing invariant ([`cd40279`](https://github.com/ister-app/player/commit/cd40279))
- test(images): cover ArtworkImage.providerFor ([`ad6138d`](https://github.com/ister-app/player/commit/ad6138d))
- test(images): require artwork to go through ArtworkImage ([`7c41880`](https://github.com/ister-app/player/commit/7c41880))
- perf(images): tune the Flutter image cache per platform ([`2e5546a`](https://github.com/ister-app/player/commit/2e5546a))
- perf(images): make the comic and epub decode caps work on web ([`4427cdb`](https://github.com/ister-app/player/commit/4427cdb))
- perf(images): cap the player backdrop, the accent decode and published artwork ([`9c1e1d4`](https://github.com/ister-app/player/commit/9c1e1d4))
- perf(images): size the remaining artwork call sites ([`69eec9f`](https://github.com/ister-app/player/commit/69eec9f))
- perf(images): size carousel and grid artwork from its tile width ([`9d91064`](https://github.com/ister-app/player/commit/9d91064))

### Run

```sh
docker pull ghcr.io/ister-app/player:2.7.0
```

**Full changelog**: https://github.com/ister-app/player/compare/v2.6.0...v2.7.0

## player v2.6.0

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:2.6.0` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Features

- feat(ui): card tiles with captions below artwork and three-column phone grids ([`6051c05`](https://github.com/ister-app/player/commit/6051c05))

### Other

- ci(e2e): dump the app's threads, not xvfb-run's, in the hang dump ([`b7cdfa1`](https://github.com/ister-app/player/commit/b7cdfa1))
- ci(e2e): tail the harness trace from a file — the tool prints app output only after the test ([`057132c`](https://github.com/ister-app/player/commit/057132c))
- ci(e2e): per-file timeout, hang dump and an in-test watchdog for silent hangs ([`a11969c`](https://github.com/ister-app/player/commit/a11969c))
- ci(ios): ship the CarPlay entitlement in release builds ([`c309bf5`](https://github.com/ister-app/player/commit/c309bf5))

### Run

```sh
docker pull ghcr.io/ister-app/player:2.6.0
```

**Full changelog**: https://github.com/ister-app/player/compare/v2.5.0...v2.6.0

## player v2.5.0

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:2.5.0` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Features

- feat(comic): read pdf volumes via server-rendered pages on all platforms ([`a89b16f`](https://github.com/ister-app/player/commit/a89b16f))
- feat: native controller support in desktop TV mode ([`1c0d814`](https://github.com/ister-app/player/commit/1c0d814))
- feat(ios): CarPlay browse via the audio_service fork ([`e7f2bf6`](https://github.com/ister-app/player/commit/e7f2bf6))
- feat: controller-driven TV mode on desktop ([`5aa03f7`](https://github.com/ister-app/player/commit/5aa03f7))
- feat(linux): fullscreen undecorated window under gamescope ([`4cee26c`](https://github.com/ister-app/player/commit/4cee26c))

### Fixes

- fix(ios): audio-session guard and an in-app audio diagnostics panel ([`b45219b`](https://github.com/ister-app/player/commit/b45219b))
- fix: back navigation for keyboard-driven TV mode ([`98da4db`](https://github.com/ister-app/player/commit/98da4db))
- fix(flatpak): make VA-API hardware decode explicit ([`26e3f4a`](https://github.com/ister-app/player/commit/26e3f4a))
- fix(flatpak): build mpv against the bundled FFmpeg 9 ([`87d7379`](https://github.com/ister-app/player/commit/87d7379))
- fix(macos): keep the restricted keychain entitlement out of ad-hoc builds ([`11d6a7b`](https://github.com/ister-app/player/commit/11d6a7b))
- fix(player): predict the audio language so late HLS audio can't beat the subtitle rule ([`733977a`](https://github.com/ister-app/player/commit/733977a))
- fix(player): keep in-manifest srt renditions out of the track list on mpv >= 0.40 ([`6510e98`](https://github.com/ister-app/player/commit/6510e98))

### Other

- ci(e2e): fail fast on schema skew and stop hiding red runs ([`c2fdd14`](https://github.com/ister-app/player/commit/c2fdd14))
- ci: temporary TestFlight upload for every iOS feature-branch commit ([`e9555ed`](https://github.com/ister-app/player/commit/e9555ed))
- build: bump audio_service fork (CarPlay compile fix) ([`e7321f7`](https://github.com/ister-app/player/commit/e7321f7))
- build: pin audio_service fork to feat/carplay-audio ([`d861cd5`](https://github.com/ister-app/player/commit/d861cd5))
- build: bump Flutter to 3.47.2 and upgrade dependencies ([`9c78fed`](https://github.com/ister-app/player/commit/9c78fed))
- chore: route the FPS probe through the logger ([`3182bd8`](https://github.com/ister-app/player/commit/3182bd8))
- chore: env-gated frame-pacing probe (ISTER_FPS_PROBE=1) ([`8a4c77a`](https://github.com/ister-app/player/commit/8a4c77a))
- chore: keep the analyzer out of flatpak-build-test ([`afd0857`](https://github.com/ister-app/player/commit/afd0857))
- docs: SteamOS setup guide (Steam Deck and Steam Machine) ([`c01837d`](https://github.com/ister-app/player/commit/c01837d))

### Other changes

- Revert "ci: temporary TestFlight upload for every iOS feature-branch commit" ([`4143365`](https://github.com/ister-app/player/commit/4143365))

### Run

```sh
docker pull ghcr.io/ister-app/player:2.5.0
```

**Full changelog**: https://github.com/ister-app/player/compare/v2.4.0...v2.5.0

## player v2.4.0

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:2.4.0` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Features

- feat(macos): ship a signed TestFlight pkg with each release ([`b1c41df`](https://github.com/ister-app/player/commit/b1c41df))

### Run

```sh
docker pull ghcr.io/ister-app/player:2.4.0
```

**Full changelog**: https://github.com/ister-app/player/compare/v2.3.0...v2.4.0

## player v2.3.0

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:2.3.0` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Features

- feat(ios): ship a signed TestFlight build with each release ([`32967b1`](https://github.com/ister-app/player/commit/32967b1))

### Other

- ci(release): archive iOS unsigned and sign at export via cloud signing ([`e3eabc0`](https://github.com/ister-app/player/commit/e3eabc0))
- ci(release): sign the iOS archive with explicit xcodebuild auth flags ([`8e461e8`](https://github.com/ister-app/player/commit/8e461e8))

### Run

```sh
docker pull ghcr.io/ister-app/player:2.3.0
```

**Full changelog**: https://github.com/ister-app/player/compare/v2.2.0...v2.3.0

## player v2.2.0

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:2.2.0` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Features

- feat(downloads): keep the screen awake while downloading on iOS ([`6199aa6`](https://github.com/ister-app/player/commit/6199aa6))
- feat(ios): add the iOS runner project ([`e5a257e`](https://github.com/ister-app/player/commit/e5a257e))

### Fixes

- fix(downloads): resolve the action's dependencies before the menu closes ([`4ab6c3d`](https://github.com/ister-app/player/commit/4ab6c3d))
- fix(ios): give iOS its own device name, demuxer budget and transition ([`ca6128e`](https://github.com/ister-app/player/commit/ca6128e))

### Dependency updates

- chore(deps): update gradle to v9.7.1 and com.android.application to v9.3.2 ([`acc979e`](https://github.com/ister-app/player/commit/acc979e))
- fix(deps): update pdfrx to 2.5.0 ([`1c487c4`](https://github.com/ister-app/player/commit/1c487c4))

### Other

- ci(e2e): pin the chart that waits for the per-file scan analysis ([`e02cf94`](https://github.com/ister-app/player/commit/e02cf94))
- test: silence the media_kit video channel where the handler is built ([`f4045b7`](https://github.com/ister-app/player/commit/f4045b7))
- docs: document iOS as a supported platform ([`09e833a`](https://github.com/ister-app/player/commit/09e833a))
- ci: add an iOS compile gate ([`f0b4cae`](https://github.com/ister-app/player/commit/f0b4cae))

### Run

```sh
docker pull ghcr.io/ister-app/player:2.2.0
```

**Full changelog**: https://github.com/ister-app/player/compare/v2.1.1...v2.2.0

## player v2.1.1

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:2.1.1` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Fixes

- fix(notification): re-publish the session after a service recreate ([`f8cd0ff`](https://github.com/ister-app/player/commit/f8cd0ff))

### Run

```sh
docker pull ghcr.io/ister-app/player:2.1.1
```

**Full changelog**: https://github.com/ister-app/player/compare/v2.1.0...v2.1.1

## player v2.1.0

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:2.1.0` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Features

- feat(shows): give the related-shows row bones and its own page ([`727ff0d`](https://github.com/ister-app/player/commit/727ff0d))
- feat(music): show the playback history of tracks, albums and artists ([`e8f49be`](https://github.com/ister-app/player/commit/e8f49be))
- feat: show a related-shows row on the show page ([`f47c5fe`](https://github.com/ister-app/player/commit/f47c5fe))

### Fixes

- fix(ui): give the about page one card for all data sources ([`2f427c5`](https://github.com/ister-app/player/commit/2f427c5))
- fix(ui): make the loading skeletons match the pages they stand in for ([`3a92ce5`](https://github.com/ister-app/player/commit/3a92ce5))
- fix(routing): push episodes through their show route from outside the shell ([`bc51cdb`](https://github.com/ister-app/player/commit/bc51cdb))

### Other

- test(downloads): wait for the segment window instead of the clock ([`ea9e073`](https://github.com/ister-app/player/commit/ea9e073))
- docs(tour): stop playback after the mini-player shot ([`97b2fed`](https://github.com/ister-app/player/commit/97b2fed))
- perf(images): key the image caches on a token-free url ([`5f6b5b8`](https://github.com/ister-app/player/commit/5f6b5b8))
- ci(e2e): pin the server snapshot with related shows and container history ([`667e2b6`](https://github.com/ister-app/player/commit/667e2b6))
- build(docker): pin the nginx base image to 1.31.4-alpine ([`e93727a`](https://github.com/ister-app/player/commit/e93727a))
- ci: bump actions/setup-java to v6 ([`85e1f7c`](https://github.com/ister-app/player/commit/85e1f7c))

### Run

```sh
docker pull ghcr.io/ister-app/player:2.1.0
```

**Full changelog**: https://github.com/ister-app/player/compare/v2.0.0...v2.1.0

## player v2.0.0

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:2.0.0` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Breaking changes

- feat(settings)!: clearer maintenance actions with hints, confirmation and feedback ([`6687de2`](https://github.com/ister-app/player/commit/6687de2))

### Features

- feat(metadata): show the extended TMDB metadata on detail pages ([`206512d`](https://github.com/ister-app/player/commit/206512d))
- feat(player): option to leave out subtitles in the language being spoken ([`91a1ba1`](https://github.com/ister-app/player/commit/91a1ba1))
- feat(settings): rework language preferences and name languages in the UI language ([`ac5d29e`](https://github.com/ister-app/player/commit/ac5d29e))

### Fixes

- fix(ui): stop accent extraction from disposing shared artwork images ([`05f4acd`](https://github.com/ister-app/player/commit/05f4acd))
- fix(player): keep back out of the player from emptying the navigator ([`dea0b61`](https://github.com/ister-app/player/commit/dea0b61))
- fix(settings): make the section headers stand out from the rows ([`9728137`](https://github.com/ister-app/player/commit/9728137))
- fix(ui): reserve the person page's played-track and album space while loading ([`c9d75c5`](https://github.com/ister-app/player/commit/c9d75c5))
- fix(servers): only call a server connected when it answers now ([`5f9a28e`](https://github.com/ister-app/player/commit/5f9a28e))
- fix(ui): keep a snackbar's action beside its text ([`9d4a19c`](https://github.com/ister-app/player/commit/9d4a19c))
- fix(log): keep the exported error log populated in release builds ([`635e7b6`](https://github.com/ister-app/player/commit/635e7b6))

### Other

- ci(e2e): pin the chart to bac9a05 for the scanLibraries rename ([`0352d77`](https://github.com/ister-app/player/commit/0352d77))
- ci(e2e): pin the server to the v3.0.0 release ([`3f7328f`](https://github.com/ister-app/player/commit/3f7328f))
- refactor(album): collapse the app-bar icons into one overflow menu ([`0b07477`](https://github.com/ister-app/player/commit/0b07477))
- refactor(settings): give every settings sub-page the same shape ([`f4ceed2`](https://github.com/ister-app/player/commit/f4ceed2))
- refactor(settings): group the settings screen by scope ([`20a75dd`](https://github.com/ister-app/player/commit/20a75dd))
- ci(e2e): pin the server snapshot that carries hideSubtitlesMatchingAudio ([`afe012b`](https://github.com/ister-app/player/commit/afe012b))

### Run

```sh
docker pull ghcr.io/ister-app/player:2.0.0
```

**Full changelog**: https://github.com/ister-app/player/compare/v1.19.0...v2.0.0

## player v1.19.0

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:1.19.0` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Features

- feat(player): choose an item count for the automatic sleep timer ([`50304bf`](https://github.com/ister-app/player/commit/50304bf))
- feat(settings): merge the server-activity screen into the server page ([`7a82c80`](https://github.com/ister-app/player/commit/7a82c80))
- feat: save the app error log from the settings page ([`3c6a515`](https://github.com/ister-app/player/commit/3c6a515))
- feat(history): playback history per media item with delete and mark-played ([`e71d8d4`](https://github.com/ister-app/player/commit/e71d8d4))
- feat(shows): scroll the overview to the video player when an episode starts ([`1d98b67`](https://github.com/ister-app/player/commit/1d98b67))
- feat(player): sleep timer in the video controls ([`3e5a046`](https://github.com/ister-app/player/commit/3e5a046))
- feat(player): stop returns the video page to its cover and play button ([`1dbf7fa`](https://github.com/ister-app/player/commit/1dbf7fa))
- feat(downloads): choose which connections downloads may use ([`7ad11b8`](https://github.com/ister-app/player/commit/7ad11b8))
- feat(downloads): keep the next unwatched episodes downloaded ([`439260e`](https://github.com/ister-app/player/commit/439260e))
- feat(servers): guided add-server flow and a friendlier server overview ([`4585f5d`](https://github.com/ister-app/player/commit/4585f5d))
- feat(video): show the cover with a play button before playing, and until the stream runs ([`fe6f7d2`](https://github.com/ister-app/player/commit/fe6f7d2))
- feat(downloads): list cached music under one entry ([`5bcac5c`](https://github.com/ister-app/player/commit/5bcac5c))
- feat(downloads): show the downloads pages inside the server shell ([`0db9d7a`](https://github.com/ister-app/player/commit/0db9d7a))
- feat(downloads): read downloaded epubs, cbz and pdf files offline ([`f28548b`](https://github.com/ister-app/player/commit/f28548b))
- feat(downloads): keep downloads running in the background on Android ([`3dd0670`](https://github.com/ister-app/player/commit/3dd0670))
- feat(downloads): download episodes that share one media file ([`a88ca96`](https://github.com/ister-app/player/commit/a88ca96))
- feat(downloads): offline downloads, local playback and a music cache ([`5b5d459`](https://github.com/ister-app/player/commit/5b5d459))

### Fixes

- fix(player): rotate fullscreen video to both landscape sides ([`0420dbd`](https://github.com/ister-app/player/commit/0420dbd))
- fix(search): open the episode page when an episode result is tapped ([`981d517`](https://github.com/ister-app/player/commit/981d517))
- fix(player): slide sheets up from the bottom of the window ([`de44720`](https://github.com/ister-app/player/commit/de44720))
- fix(cast): show the cast without bands of empty space ([`3abae00`](https://github.com/ister-app/player/commit/3abae00))
- fix(player): no "episode 0" flash when returning from the mini player ([`90ac35f`](https://github.com/ister-app/player/commit/90ac35f))
- fix(downloads): one token refresh when requests run in parallel ([`fa239cd`](https://github.com/ister-app/player/commit/fa239cd))
- fix(home): continue-watching row no longer breaks after an episode page visit ([`c97f3b9`](https://github.com/ister-app/player/commit/c97f3b9))
- fix(downloads): label episode downloads with their season ([`ec89baf`](https://github.com/ister-app/player/commit/ec89baf))
- fix(downloads): clearer row status and auto-retry after a token rejection ([`ed1c091`](https://github.com/ister-app/player/commit/ed1c091))
- fix(downloads): start a downloaded video while its page is showing ([`ee2a80c`](https://github.com/ister-app/player/commit/ee2a80c))
- fix(downloads): retry network failures on their own ([`4087d49`](https://github.com/ister-app/player/commit/4087d49))
- fix(downloads): keep the Android foreground service up between downloads ([`df2e60c`](https://github.com/ister-app/player/commit/df2e60c))
- fix(downloads): tell what 'fill cache now' did ([`fb1f41c`](https://github.com/ister-app/player/commit/fb1f41c))
- fix(player): let the portrait cover shrink so the bottom bar stays on screen ([`6faf2d6`](https://github.com/ister-app/player/commit/6faf2d6))

### Other

- ci(e2e): pin the server to the 2.19.1-snapshot line for playback history ([`f5a0fbb`](https://github.com/ister-app/player/commit/f5a0fbb))
- perf(downloads): run the download on a background isolate ([`8efc990`](https://github.com/ister-app/player/commit/8efc990))
- perf(downloads): fetch segments in a bounded window per playlist ([`47c1eca`](https://github.com/ister-app/player/commit/47c1eca))
- ci(e2e): capture why a container died in the kind diagnostics ([`3293d59`](https://github.com/ister-app/player/commit/3293d59))

### Run

```sh
docker pull ghcr.io/ister-app/player:1.19.0
```

**Full changelog**: https://github.com/ister-app/player/compare/v1.18.0...v1.19.0

## player v1.18.0

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:1.18.0` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Features

- feat(person): play the recently added tab as an artist queue and show the added date ([`0044063`](https://github.com/ister-app/player/commit/0044063))
- feat(person): show appears-on albums and recently added tracks ([`9593b05`](https://github.com/ister-app/player/commit/9593b05))

### Fixes

- fix(e2e): generate the Dragonfly s01e08 subtitle fixture in CI ([`4d5abc8`](https://github.com/ister-app/player/commit/4d5abc8))

### Other

- ci(e2e): pin the server to 2.17.1-snapshot, v2.17.0 released before the recently-added API ([`69dd7ec`](https://github.com/ister-app/player/commit/69dd7ec))
- docs: warn that the darwin libmpv pins live in Package.swift, not the Makefiles ([`f5d1033`](https://github.com/ister-app/player/commit/f5d1033))

### Run

```sh
docker pull ghcr.io/ister-app/player:1.18.0
```

**Full changelog**: https://github.com/ister-app/player/compare/v1.17.3...v1.18.0

## player v1.17.3

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:1.17.3` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Run

```sh
docker pull ghcr.io/ister-app/player:1.17.3
```

**Full changelog**: https://github.com/ister-app/player/compare/v1.17.2...v1.17.3

## player v1.17.2

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:1.17.2` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Run

```sh
docker pull ghcr.io/ister-app/player:1.17.2
```

**Full changelog**: https://github.com/ister-app/player/compare/v1.17.1...v1.17.2

## player v1.17.1

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:1.17.1` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Fixes

- fix(player): stop losing a seek issued while the file still loads ([`46edc38`](https://github.com/ister-app/player/commit/46edc38))
- fix(player): re-pin media-kit so mpv's event pump keeps running on Android ([`dfb182b`](https://github.com/ister-app/player/commit/dfb182b))

### Other

- ci: pin the chart that publishes the e2e API port ([`4bdee09`](https://github.com/ister-app/player/commit/4bdee09))
- test(player): scrub back inside the demuxer's back buffer ([`6117d24`](https://github.com/ister-app/player/commit/6117d24))
- docs: describe the media_kit fork and the libmpv build chain ([`1dd80ab`](https://github.com/ister-app/player/commit/1dd80ab))

### Run

```sh
docker pull ghcr.io/ister-app/player:1.17.1
```

**Full changelog**: https://github.com/ister-app/player/compare/v1.17.0...v1.17.1

## player v1.17.0

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:1.17.0` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Features

- feat(player): wrap the skip buttons around play/pause ([`955a2da`](https://github.com/ister-app/player/commit/955a2da))
- feat(player): show skip-intro earlier and count down the auto-skip ([`ad4ec82`](https://github.com/ister-app/player/commit/ad4ec82))
- feat(player): brightness/device-volume swipes and exponential seek ([`13fc8b3`](https://github.com/ister-app/player/commit/13fc8b3))

### Fixes

- fix(player): pin media-kit with the Android video-out-params surface fix ([`0ebe457`](https://github.com/ister-app/player/commit/0ebe457))
- fix(player): boot straight into the server shell, without the list below it ([`79cd8c4`](https://github.com/ister-app/player/commit/79cd8c4))
- fix(player): stop snapshotting page transitions over the video texture ([`3c76e4b`](https://github.com/ister-app/player/commit/3c76e4b))
- fix(player): bump media-kit fork so video-crop resizes the texture ([`46c1bf8`](https://github.com/ister-app/player/commit/46c1bf8))
- fix(player): scale the video crop to mpv's coded frame, not the display size ([`df60d1c`](https://github.com/ister-app/player/commit/df60d1c))

### Dependency updates

- chore(deps): upgrade locked dependencies ([`08c642e`](https://github.com/ister-app/player/commit/08c642e))

### Run

```sh
docker pull ghcr.io/ister-app/player:1.17.0
```

**Full changelog**: https://github.com/ister-app/player/compare/v1.16.0...v1.17.0

## player v1.16.0

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:1.16.0` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Features

- feat(player): human-readable server activity screen ([`03c3aff`](https://github.com/ister-app/player/commit/03c3aff))
- feat(player): surface segment skip in the shared player view and remote control ([`b3a757e`](https://github.com/ister-app/player/commit/b3a757e))
- feat(player): skip-intro and next-episode buttons with auto-skip setting ([`5fa9ea4`](https://github.com/ister-app/player/commit/5fa9ea4))
- feat(player): expose media segments and autoSkipIntro in schema and fragments ([`97047bd`](https://github.com/ister-app/player/commit/97047bd))

### Fixes

- fix(player): read decoded video size from videoParams/rect for the crop ([`c03d43c`](https://github.com/ister-app/player/commit/c03d43c))

### Other

- test(player): cover intro/outro skip end-to-end and pin the segment fixtures ([`4875808`](https://github.com/ister-app/player/commit/4875808))

### Run

```sh
docker pull ghcr.io/ister-app/player:1.16.0
```

**Full changelog**: https://github.com/ister-app/player/compare/v1.15.0...v1.16.0

## player v1.15.0

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:1.15.0` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Features

- feat(player): apply server-detected crop and add zoom-to-fill toggle ([`d45ccaa`](https://github.com/ister-app/player/commit/d45ccaa))
- feat(player): custom video player controls ([`42d90e3`](https://github.com/ister-app/player/commit/42d90e3))
- feat(episodes): play and surface multi-episode files (s04e06-e07) ([`977f87f`](https://github.com/ister-app/player/commit/977f87f))
- feat(windows): system media controls through SMTC ([`7195979`](https://github.com/ister-app/player/commit/7195979))
- feat(desktop): add the windows and macos runner projects ([`51db4d8`](https://github.com/ister-app/player/commit/51db4d8))

### Fixes

- fix(player): correct external-subtitle timing against the TS timeline ([`959ea1d`](https://github.com/ister-app/player/commit/959ea1d))
- fix(player): side-load native subtitles as external SRTs ([`ee2fd0f`](https://github.com/ister-app/player/commit/ee2fd0f))
- fix(player): seek without stream re-open and surface HLS subtitles again ([`196fa24`](https://github.com/ister-app/player/commit/196fa24))
- fix(ci): repoint the e2e server pin to 2.13.0 for targetDeviceId and mediaFileParts ([`e651e6e`](https://github.com/ister-app/player/commit/e651e6e))
- fix(web): retry playback after a swallowed autoplay rejection ([`b617e4c`](https://github.com/ister-app/player/commit/b617e4c))
- fix(windows): silence the experimental-coroutine deprecation error ([`ac1a3b9`](https://github.com/ister-app/player/commit/ac1a3b9))
- fix(linux): drop the unused runner/ copy of the GTK runner ([`8b3d235`](https://github.com/ister-app/player/commit/8b3d235))

### Other

- test(player): detect stream re-open via track-list reset instead of timing ([`406eddc`](https://github.com/ister-app/player/commit/406eddc))
- test(player): probe raw sub-text for duplicate cue rendering ([`7601682`](https://github.com/ister-app/player/commit/7601682))
- docs(player): pin down why native subtitles must be WEBVTT, add mpv probe ([`0b750c5`](https://github.com/ister-app/player/commit/0b750c5))
- build(player): bump media-kit pin for dependency refresh and hls.js 1.7.0 ([`5187ea5`](https://github.com/ister-app/player/commit/5187ea5))
- build(player): bump media-kit pin for subtitle cleanup and extension_picky ([`e21b65d`](https://github.com/ister-app/player/commit/e21b65d))
- perf(player): use optimizedDeepEquals for cache rebroadcasts ([`72aa60e`](https://github.com/ister-app/player/commit/72aa60e))
- ci: dedupe release version stamping and cache the desktop release builds ([`8c05351`](https://github.com/ister-app/player/commit/8c05351))
- chore: ignore the Swift Package Manager build directories ([`9fa2178`](https://github.com/ister-app/player/commit/9fa2178))
- docs: document the windows and macos builds ([`0eae09f`](https://github.com/ister-app/player/commit/0eae09f))
- ci: build windows and macos, and attach their zips to the release ([`5e78636`](https://github.com/ister-app/player/commit/5e78636))

### Run

```sh
docker pull ghcr.io/ister-app/player:1.15.0
```

**Full changelog**: https://github.com/ister-app/player/compare/v1.14.1...v1.15.0

## player v1.14.1

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:1.14.1` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Other

- build(flatpak): update the mpv stack to FFmpeg 9 ([`c2afc6a`](https://github.com/ister-app/player/commit/c2afc6a))

### Run

```sh
docker pull ghcr.io/ister-app/player:1.14.1
```

**Full changelog**: https://github.com/ister-app/player/compare/v1.14.0...v1.14.1

## player v1.14.0

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:1.14.0` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Features

- feat(player): fit the queue tabs to the viewport instead of growing past it ([`6ee0abb`](https://github.com/ister-app/player/commit/6ee0abb))
- feat(devices): pull a playing queue to this device (HANDOFF_QUEUE) ([`87395ec`](https://github.com/ister-app/player/commit/87395ec))

### Fixes

- fix(playback): don't crash starting an item whose media file isn't ready ([`05f997b`](https://github.com/ister-app/player/commit/05f997b))

### Run

```sh
docker pull ghcr.io/ister-app/player:1.14.0
```

**Full changelog**: https://github.com/ister-app/player/compare/v1.13.0...v1.14.0

## player v1.13.0

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:1.13.0` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Features

- feat(player): toggle sort direction by re-clicking the sort field ([`829c84b`](https://github.com/ister-app/player/commit/829c84b))
- feat: bake last_update frontmatter into the docs zip ([`32fb447`](https://github.com/ister-app/player/commit/32fb447))
- feat(player): switch servers from the home title and surface refresh ([`a36d7fb`](https://github.com/ister-app/player/commit/a36d7fb))
- feat(player): park the queue on the next item when the item sleep timer ends ([`e21e8e2`](https://github.com/ister-app/player/commit/e21e8e2))
- feat(player): sleep timer and listen-together beside the overflow menu ([`758f18f`](https://github.com/ister-app/player/commit/758f18f))
- feat(player): move the secondary player actions to a bottom action bar ([`0b17169`](https://github.com/ister-app/player/commit/0b17169))
- feat(player): stop playback from the players and the mini player ([`edaffc0`](https://github.com/ister-app/player/commit/edaffc0))

### Fixes

- fix(e2e): stop the app cache from shadowing gqlRaw server-state probes ([`79186f7`](https://github.com/ister-app/player/commit/79186f7))
- fix(ci): repoint the e2e server pin to the snapshot that has STOP ([`b677820`](https://github.com/ister-app/player/commit/b677820))
- fix(player): show name on episode cards and year on show cards ([`8c53542`](https://github.com/ister-app/player/commit/8c53542))
- fix(player): reset per-server state when switching servers in place ([`a15465f`](https://github.com/ister-app/player/commit/a15465f))

### Other

- test(e2e): dump the server-side queue when the watch-status wait fails ([`c8d05a4`](https://github.com/ister-app/player/commit/c8d05a4))
- chore: drop stray resume-sync-play scratch file ([`e0b3ed0`](https://github.com/ister-app/player/commit/e0b3ed0))
- test(e2e): harden the movie watch-status wait against starved CI nodes ([`45dd946`](https://github.com/ister-app/player/commit/45dd946))

### Run

```sh
docker pull ghcr.io/ister-app/player:1.13.0
```

**Full changelog**: https://github.com/ister-app/player/compare/v1.12.0...v1.13.0

## player v1.12.0

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:1.12.0` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Features

- feat(player): end playback locally when the shared session goes away ([`407f25e`](https://github.com/ister-app/player/commit/407f25e))
- feat(player): media-type artwork placeholder in the player views ([`3478407`](https://github.com/ister-app/player/commit/3478407))
- feat(player): watch-together entry points on the video surface ([`2377b90`](https://github.com/ister-app/player/commit/2377b90))
- feat(follow): watch-together wording for video sessions ([`65492c3`](https://github.com/ister-app/player/commit/65492c3))
- feat(follow): open the video page when following a watch session ([`934f342`](https://github.com/ister-app/player/commit/934f342))
- feat(player): unify listen-along actions into one listen-together sheet ([`e498960`](https://github.com/ister-app/player/commit/e498960))

### Fixes

- fix(player): close the video page when the queue ends instead of freezing on the last frame ([`63e77e1`](https://github.com/ister-app/player/commit/63e77e1))
- fix(tv): keep D-pad moves inside the scrollable so below-the-fold content is reachable ([`272134c`](https://github.com/ister-app/player/commit/272134c))
- fix(player): scale the mpv demuxer cache to device RAM ([`d4c55f0`](https://github.com/ister-app/player/commit/d4c55f0))
- fix(follow): leave follow mode when starting own playback ([`bf716e1`](https://github.com/ister-app/player/commit/bf716e1))
- fix(player): recover from silently dead websockets ([`59b6402`](https://github.com/ister-app/player/commit/59b6402))

### Other

- ci: drop the stale pub-cache fallback that corrupts resolution after a git pin bump ([`e1b9846`](https://github.com/ister-app/player/commit/e1b9846))
- build: refresh dependency lock ([`cd2c53c`](https://github.com/ister-app/player/commit/cd2c53c))
- perf(player): quiet resume after a remote play command ([`457e2da`](https://github.com/ister-app/player/commit/457e2da))
- perf(player): slim response for the progress heartbeat ([`7042ac9`](https://github.com/ister-app/player/commit/7042ac9))
- perf(player): keep heartbeat mutations out of the GraphQL cache ([`0e776e4`](https://github.com/ister-app/player/commit/0e776e4))
- build: bump media-kit fork for the linux triple-buffer black-flash fix ([`2d58cac`](https://github.com/ister-app/player/commit/2d58cac))
- refactor(player): extract SessionListenersList from the listeners sheet ([`352a069`](https://github.com/ister-app/player/commit/352a069))

### Run

```sh
docker pull ghcr.io/ister-app/player:1.12.0
```

**Full changelog**: https://github.com/ister-app/player/compare/v1.11.0...v1.12.0

## player v1.11.0

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:1.11.0` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Features

- feat(books): show whole-book progress in continue watching ([`762fd73`](https://github.com/ister-app/player/commit/762fd73))
- feat(player): announce the sleep timer and let it count media items ([`a701ee7`](https://github.com/ister-app/player/commit/a701ee7))
- feat(player): give the remote control the same player as local playback ([`2c336ba`](https://github.com/ister-app/player/commit/2c336ba))
- feat(devices): show and remove the devices listening along ([`833c247`](https://github.com/ister-app/player/commit/833c247))

### Fixes

- fix(player): refresh the continue-watching row once per item switch ([`2bc8603`](https://github.com/ister-app/player/commit/2bc8603))
- fix(player): hide listen-along for your own playing session ([`dd3c961`](https://github.com/ister-app/player/commit/dd3c961))

### Other

- refactor(player): share the queue logic between the local and remote player ([`d51d9bc`](https://github.com/ister-app/player/commit/d51d9bc))

### Run

```sh
docker pull ghcr.io/ister-app/player:1.11.0
```

**Full changelog**: https://github.com/ister-app/player/compare/v1.10.0...v1.11.0

## player v1.10.0

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:1.10.0` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Features

- feat(devices): play on, hand off to and listen along on another device ([`0fbe245`](https://github.com/ister-app/player/commit/0fbe245))
- feat(devices): devices settings page ([`5a68ba7`](https://github.com/ister-app/player/commit/5a68ba7))
- feat(devices): device registration and command channel ([`d4d6fca`](https://github.com/ister-app/player/commit/d4d6fca))
- feat(playlist): create a playlist from the add-to-playlist sheet ([`87601bf`](https://github.com/ister-app/player/commit/87601bf))
- feat(playlist): cover mosaic and artwork rows for every playlist kind ([`4c0a1f1`](https://github.com/ister-app/player/commit/4c0a1f1))
- feat(playlist): play a smart playlist from the tapped track ([`b0098a0`](https://github.com/ister-app/player/commit/b0098a0))
- feat(library): save the browse filter as a smart playlist ([`26b054f`](https://github.com/ister-app/player/commit/26b054f))
- feat(auto): playlists in the Android Auto browse tree ([`414f9d4`](https://github.com/ister-app/player/commit/414f9d4))
- feat(library): playlists with manual items and smart filters ([`f92c9cf`](https://github.com/ister-app/player/commit/f92c9cf))
- feat(player): tight audio sync for listen-along (same-room mode) ([`0381f28`](https://github.com/ister-app/player/commit/0381f28))
- feat(player): listen along with another device's play queue ([`5b2bca0`](https://github.com/ister-app/player/commit/5b2bca0))
- feat(library): custom filters with saved views and filtered play queues ([`c54a2d6`](https://github.com/ister-app/player/commit/c54a2d6))
- feat(library): browse kind switcher and grid/list layout toggle ([`7dfa99b`](https://github.com/ister-app/player/commit/7dfa99b))

### Fixes

- fix(ci): pin the chart with widened database probe timeouts ([`027a161`](https://github.com/ister-app/player/commit/027a161))
- fix(ci): pin server 2.7.1-snapshot for the listen-along tight-sync schema ([`09a4438`](https://github.com/ister-app/player/commit/09a4438))
- fix(player): stop watchdog and progress sync reverting the previous item during a queue switch ([`c198bc5`](https://github.com/ister-app/player/commit/c198bc5))

### Other

- test(e2e): playlist playback against the kind deployment ([`7c844d9`](https://github.com/ister-app/player/commit/7c844d9))

### Run

```sh
docker pull ghcr.io/ister-app/player:1.10.0
```

**Full changelog**: https://github.com/ister-app/player/compare/v1.9.0...v1.10.0

## player v1.9.0

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:1.9.0` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Features

- feat(auto): resume the last music play queue in Android Auto ([`90937ec`](https://github.com/ister-app/player/commit/90937ec))
- feat(auto): render discover sections as cover grids under clickable headers ([`884b783`](https://github.com/ister-app/player/commit/884b783))
- feat(player): restore the last music play queue paused after a restart ([`ecd2aff`](https://github.com/ister-app/player/commit/ecd2aff))
- feat(rating): tint rating stars with the page accent colour ([`9563645`](https://github.com/ister-app/player/commit/9563645))
- feat(library): move the library switcher into the app-bar title ([`707d5ad`](https://github.com/ister-app/player/commit/707d5ad))
- feat(artist): play the ranked artist list as the queue ([`d92000e`](https://github.com/ister-app/player/commit/d92000e))
- feat: navigate to the artist/album page from the player's metadata lines ([`e2b3949`](https://github.com/ister-app/player/commit/e2b3949))
- feat: inline the Android Auto discover groups in the library views ([`562b168`](https://github.com/ister-app/player/commit/562b168))
- feat: restyle the library view switch as scrolling text pills ([`e5852d2`](https://github.com/ister-app/player/commit/e5852d2))
- feat: discover groups in the Android Auto browse tree ([`ea55d85`](https://github.com/ister-app/player/commit/ea55d85))
- feat: link the Ister website and GitHub from the about page ([`c970978`](https://github.com/ister-app/player/commit/c970978))
- feat: make every page URL-addressable for bookmarks and deep links ([`90687fc`](https://github.com/ister-app/player/commit/90687fc))
- feat: clickable carousel headers opening full vertical lists ([`9fa418e`](https://github.com/ister-app/player/commit/9fa418e))

### Fixes

- fix: don't bounce a fresh music play to the start screen ([`814a7c1`](https://github.com/ister-app/player/commit/814a7c1))
- fix(ci): fall back to the next same-major server release when the pinned patch was never released ([`eaeb3a5`](https://github.com/ister-app/player/commit/eaeb3a5))
- fix: readable card captions on narrow continue-watching grids ([`7a6e2d2`](https://github.com/ister-app/player/commit/7a6e2d2))

### Other

- build(android): compile against SDK 37 for permission_handler 13 ([`0c60f75`](https://github.com/ister-app/player/commit/0c60f75))

### Run

```sh
docker pull ghcr.io/ister-app/player:1.9.0
```

**Full changelog**: https://github.com/ister-app/player/compare/v1.8.0...v1.9.0

## player v1.8.0

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:1.8.0` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Features

- feat: match the person-page play buttons to the album page ([`5eb3d49`](https://github.com/ister-app/player/commit/5eb3d49))
- feat: put the artist top-track lists behind shared tabs ([`526c8c0`](https://github.com/ister-app/player/commit/526c8c0))
- feat: discover view with per-type top-list carousels on the library tab ([`921cd5c`](https://github.com/ister-app/player/commit/921cd5c))
- feat: sleep timer with automatic start window ([`2174631`](https://github.com/ister-app/player/commit/2174631))
- feat: most played, last played and highest rated tracks on the artist page ([`aba664b`](https://github.com/ister-app/player/commit/aba664b))

### Fixes

- fix: drop late play-queue responses from a replaced queue ([`87c7c80`](https://github.com/ister-app/player/commit/87c7c80))
- fix: show source attribution on the show overview page ([`24be092`](https://github.com/ister-app/player/commit/24be092))
- fix: keep the album stats visible on narrow screens ([`2af88a3`](https://github.com/ister-app/player/commit/2af88a3))
- fix: only auto-add the web hosting origin when it serves an Ister well-known ([`0854972`](https://github.com/ister-app/player/commit/0854972))
- fix: hide the app navigation chrome when a reader is fullscreen ([`e96eb2c`](https://github.com/ister-app/player/commit/e96eb2c))

### Other

- ci: pin e2e server to released 2.4.0 (was 2.3.1-snapshot) ([`8b55ec0`](https://github.com/ister-app/player/commit/8b55ec0))
- ci: run e2e against server 2.3.1-snapshot for the discover top-lists ([`3d63619`](https://github.com/ister-app/player/commit/3d63619))
- test: pin the sleep timer button and sheet flow in the player ([`2098b27`](https://github.com/ister-app/player/commit/2098b27))
- docs: add SEO descriptions and link the published docs site ([`f1622c6`](https://github.com/ister-app/player/commit/f1622c6))
- docs: add GPLv3 license ([`a9bbdab`](https://github.com/ister-app/player/commit/a9bbdab))

### Run

```sh
docker pull ghcr.io/ister-app/player:1.8.0
```

**Full changelog**: https://github.com/ister-app/player/compare/v1.7.0...v1.8.0

## player v1.7.0

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:1.7.0` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Features

- feat: add a whole album to the play queue from the album page ([`64ebca7`](https://github.com/ister-app/player/commit/64ebca7))
- feat: reader fullscreen toggle, typography settings and epub tap zones ([`3b785e6`](https://github.com/ister-app/player/commit/3b785e6))

### Fixes

- fix: always show the play queue tabs, with an empty state ([`d023b24`](https://github.com/ister-app/player/commit/d023b24))
- fix: keep the audio_service notification icons through release resource shrinking ([`e2232c3`](https://github.com/ister-app/player/commit/e2232c3))
- fix: request notification permission so the Android media notification shows again ([`b9bd951`](https://github.com/ister-app/player/commit/b9bd951))

### Other

- ci: count a lost result event after an all-green run as a pass ([`fdb5f33`](https://github.com/ister-app/player/commit/fdb5f33))
- build: update oidc to 3.x ([`1941156`](https://github.com/ister-app/player/commit/1941156))

### Run

```sh
docker pull ghcr.io/ister-app/player:1.7.0
```

**Full changelog**: https://github.com/ister-app/player/compare/v1.6.0...v1.7.0

## player v1.6.0

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:1.6.0` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Features

- feat: freshen up the person page ([`30c92b3`](https://github.com/ister-app/player/commit/30c92b3))
- feat: play audiobooks directly from the Android Auto book list ([`d0a5a3e`](https://github.com/ister-app/player/commit/d0a5a3e))
- feat: preview the hovered rating value on the rating stars ([`a9098fe`](https://github.com/ister-app/player/commit/a9098fe))
- feat: polish the album page with disc grouping and scroll-to-track from search ([`55e4131`](https://github.com/ister-app/player/commit/55e4131))

### Fixes

- fix: show a not-found message when a person fails to load ([`5ed334f`](https://github.com/ister-app/player/commit/5ed334f))
- fix: keep the TV focus highlight off rows whose menu button holds focus ([`cd9d1c8`](https://github.com/ister-app/player/commit/cd9d1c8))

### Dependency updates

- chore(deps): upgrade pub dependencies ([`10475cf`](https://github.com/ister-app/player/commit/10475cf))
- chore(deps): update github actions (major) ([`574c9db`](https://github.com/ister-app/player/commit/574c9db))
- chore(deps): update com.android.application to v9.3.1 and kotlin.android to v2.4.10 ([`86bfbfd`](https://github.com/ister-app/player/commit/86bfbfd))
- chore(deps): update gradle to v9.6.1 ([`f128ea6`](https://github.com/ister-app/player/commit/f128ea6))
- chore(deps): update dependency flutter to v3.44.8 ([`214c0ae`](https://github.com/ister-app/player/commit/214c0ae))

### Other

- test: cover the per-track artist line on the album page ([`b7703c9`](https://github.com/ister-app/player/commit/b7703c9))

### Run

```sh
docker pull ghcr.io/ister-app/player:1.6.0
```

**Full changelog**: https://github.com/ister-app/player/compare/v1.5.0...v1.6.0

## player v1.5.0

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:1.5.0` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Features

- feat: browse audiobooks and podcasts in Android Auto ([`ac984e4`](https://github.com/ister-app/player/commit/ac984e4))

### Other

- docs: add installation chapter linking releases and the web app ([`191de2d`](https://github.com/ister-app/player/commit/191de2d))

### Run

```sh
docker pull ghcr.io/ister-app/player:1.5.0
```

**Full changelog**: https://github.com/ister-app/player/compare/v1.4.0...v1.5.0

## player v1.4.0

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:1.4.0` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Features

- feat: sharing & privacy controls for now-playing and remote control ([`ab42f50`](https://github.com/ister-app/player/commit/ab42f50))
- feat: gate admin actions and add library-access management UI ([`06fba69`](https://github.com/ister-app/player/commit/06fba69))
- feat: prefer local artwork over scraped provider images ([`8f0a8a9`](https://github.com/ister-app/player/commit/8f0a8a9))
- feat: apply forest logo palette to launcher/web icons and app theme ([`b133164`](https://github.com/ister-app/player/commit/b133164))
- feat: show metadata and image source attribution ([`26bca4e`](https://github.com/ister-app/player/commit/26bca4e))

### Fixes

- fix: tolerate null user name in doc-tour admin stop ([`9e4eaa3`](https://github.com/ister-app/player/commit/9e4eaa3))
- fix: hide podcast subscribe and unsubscribe for non-admins ([`81563bd`](https://github.com/ister-app/player/commit/81563bd))

### Other

- ci: pin the e2e server to the 2.2.0 release ([`6b5caa7`](https://github.com/ister-app/player/commit/6b5caa7))
- ci: let the release gate accept a chart commit sha pin ([`f3d9064`](https://github.com/ister-app/player/commit/f3d9064))
- ci: re-pin chart to the admin-aware e2e fixture ([`bada546`](https://github.com/ister-app/player/commit/bada546))
- docs: cover ratings, sharing/privacy, reader & comic options and more ([`01ebc25`](https://github.com/ister-app/player/commit/01ebc25))
- ci: re-pin chart to the reachable fixture-aware mock commit ([`70e199c`](https://github.com/ister-app/player/commit/70e199c))
- docs: document admin screens and capture them in the doc tour ([`cbb93bb`](https://github.com/ister-app/player/commit/cbb93bb))
- ci: pin the fixture-aware chart mock and server 2.1.2-snapshot ([`109b533`](https://github.com/ister-app/player/commit/109b533))
- chore: recolor the app icon greens to a lime/olive palette ([`451ef24`](https://github.com/ister-app/player/commit/451ef24))

### Run

```sh
docker pull ghcr.io/ister-app/player:1.4.0
```

**Full changelog**: https://github.com/ister-app/player/compare/v1.3.0...v1.4.0

## player v1.3.0

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:1.3.0` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Features

- feat: server-synced reading direction, fullscreen readers and comic reader extras ([`2368cee`](https://github.com/ister-app/player/commit/2368cee))

### Fixes

- fix: defer notifier writes that fire while the widget tree is building or locked ([`ca42496`](https://github.com/ister-app/player/commit/ca42496))
- fix: keep notification artwork alive after stream-token rotation ([`3928284`](https://github.com/ister-app/player/commit/3928284))
- fix: render comic libraries on the server home page ([`499862f`](https://github.com/ister-app/player/commit/499862f))

### Other

- ci: survive a commit racing onto main during a release ([`fbf805d`](https://github.com/ister-app/player/commit/fbf805d))
- ci: push the release commit and tag atomically ([`8aa774c`](https://github.com/ister-app/player/commit/8aa774c))
- test: capture all doc-tour locales in a single app run ([`7ed5491`](https://github.com/ister-app/player/commit/7ed5491))
- test: cover comic library rendering on the server home page ([`dd747cc`](https://github.com/ister-app/player/commit/dd747cc))
- ci: deploy the released web build to GitHub Pages (player.ister.app) ([`290141c`](https://github.com/ister-app/player/commit/290141c))

### Other changes

- Replace default Flutter web icons with the green chair launcher icon ([`ff04f63`](https://github.com/ister-app/player/commit/ff04f63))

### Run

```sh
docker pull ghcr.io/ister-app/player:1.3.0
```

**Full changelog**: https://github.com/ister-app/player/compare/v1.2.0...v1.3.0

## player v1.2.0

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:1.2.0` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Features

- feat: add user and architecture docs with a screenshot-capture release pipeline ([`c43f19b`](https://github.com/ister-app/player/commit/c43f19b))
- feat(test): integration e2e suite against the chart deployment in kind ([`e772c2a`](https://github.com/ister-app/player/commit/e772c2a))
- feat(comic): continue-reading tiles for comic series in the recent carousel ([`80b76a4`](https://github.com/ister-app/player/commit/80b76a4))
- feat(comic): series browsing — COMIC library grid, series page and reader dispatch ([`904abf1`](https://github.com/ister-app/player/commit/904abf1))
- feat(comic): PDF volumes via pdfium (pdfrx) in the shared page reader ([`4c03e4d`](https://github.com/ister-app/player/commit/4c03e4d))
- feat(comic): CBZ reader with zoom, RTL, spreads and page picker ([`58bf8f9`](https://github.com/ister-app/player/commit/58bf8f9))
- feat(comic): manifest client, locator, progress sync and preferences ([`7fe0375`](https://github.com/ister-app/player/commit/7fe0375))
- feat(graphql): sync schema for comics — series types, nullable Book.author, MediaFile format/pageCount ([`33c592b`](https://github.com/ister-app/player/commit/33c592b))
- feat(reader): render epubs natively instead of launching the web reader ([`49f3712`](https://github.com/ister-app/player/commit/49f3712))

### Fixes

- fix: show Book.title everywhere instead of the metadata title ([`bfa1f44`](https://github.com/ister-app/player/commit/bfa1f44))
- fix(reader): retry epub resource fetches on transient socket errors ([`08861c9`](https://github.com/ister-app/player/commit/08861c9))
- fix(player): defer the videoPageOpen bump to after the first frame ([`bef21ea`](https://github.com/ister-app/player/commit/bef21ea))
- fix(comic): label double-page spreads as a page range ([`9cb27a3`](https://github.com/ister-app/player/commit/9cb27a3))
- fix(comic): show the read button for cbz/pdf-only volumes on the book page ([`cd336d3`](https://github.com/ister-app/player/commit/cd336d3))
- fix(server-home): back-to-servers escape on the login and loading states ([`377b088`](https://github.com/ister-app/player/commit/377b088))
- fix(recent): render podcast tiles square like the podcast library carousel ([`616b37e`](https://github.com/ister-app/player/commit/616b37e))

### Dependency updates

- fix(deps): upgrade dependencies (xml 7, flutter_widget_from_html_core 0.17) ([`30f2934`](https://github.com/ister-app/player/commit/30f2934))

### Other

- ci: pin the e2e against server 2.1.0 on chart v0.4.0 ([`d7e2551`](https://github.com/ister-app/player/commit/d7e2551))
- ci: anchor the e2e-pins -snapshot gate to the value line ([`28ac708`](https://github.com/ister-app/player/commit/28ac708))
- docs: describe the docs-build pipeline in CLAUDE.md ([`ddb13e3`](https://github.com/ister-app/player/commit/ddb13e3))
- ci: retry an e2e file when the desktop runner loses the final result event ([`1825476`](https://github.com/ister-app/player/commit/1825476))
- ci: pin the e2e against testdata with silent audio tracks in the video fixtures ([`c9d184b`](https://github.com/ister-app/player/commit/c9d184b))
- ci: pin the e2e against the chart release deploying server 2.0.1 ([`679af36`](https://github.com/ister-app/player/commit/679af36))
- ci: give the integration tests an audio sink ([`82c6052`](https://github.com/ister-app/player/commit/82c6052))
- test(e2e): make the reader and audio tests deterministic on CI ([`eb78168`](https://github.com/ister-app/player/commit/eb78168))
- ci: run integration tests per file and harden the reading-progress poll ([`b7a895f`](https://github.com/ister-app/player/commit/b7a895f))
- ci: pin the e2e against chart v0.3.0 ([`37c94df`](https://github.com/ister-app/player/commit/37c94df))
- ci: skip the integration e2e cleanly when the pinned chart predates it ([`75d6042`](https://github.com/ister-app/player/commit/75d6042))
- ci: only feed KEY=value lines from the e2e pins into GITHUB_ENV ([`26c0c2f`](https://github.com/ister-app/player/commit/26c0c2f))
- ci: accept the lowercase -snapshot suffix in the release gate ([`ef70946`](https://github.com/ister-app/player/commit/ef70946))
- ci: pin the e2e against chart v0.2.2 and the current testdata commit ([`486bc8a`](https://github.com/ister-app/player/commit/486bc8a))
- docs: describe the integration e2e suite, test seam and version pins ([`782e71f`](https://github.com/ister-app/player/commit/782e71f))
- test(comic): cover the COMIC continue-reading tile in the recent carousel ([`12860de`](https://github.com/ister-app/player/commit/12860de))

### Run

```sh
docker pull ghcr.io/ister-app/player:1.2.0
```

**Full changelog**: https://github.com/ister-app/player/compare/v1.1.0...v1.2.0

## player v1.1.0

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:1.1.0` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Features

- feat: show release year / birth year next to the title on detail pages ([`da86724`](https://github.com/ister-app/player/commit/da86724))
- feat(recent): render one book tile for the merged continue-watching entry ([`1b11c4f`](https://github.com/ister-app/player/commit/1b11c4f))
- feat(person): sort albums, books and filmography newest-first ([`0ba49ab`](https://github.com/ister-app/player/commit/0ba49ab))
- feat: sort the library grid by name, date added or release year ([`c5912e9`](https://github.com/ister-app/player/commit/c5912e9))
- feat: show app version and commit hash in settings ([`a730ed4`](https://github.com/ister-app/player/commit/a730ed4))

### Fixes

- fix: show audiobook cover in its 2:3 aspect ratio in the player ([`b31dd73`](https://github.com/ister-app/player/commit/b31dd73))

### Dependency updates

- chore(deps): bump connectivity_plus, package_info_plus and uuid ([`71271fd`](https://github.com/ister-app/player/commit/71271fd))

### Run

```sh
docker pull ghcr.io/ister-app/player:1.1.0
```

**Full changelog**: https://github.com/ister-app/player/compare/v1.0.0...v1.1.0

## player v1.0.0

The web player ships as an image; the Android and Linux builds are attached to this release.

| Platform | Where |
|---|---|
| Web | `ghcr.io/ister-app/player:1.0.0` |
| Android | `app-release.apk` below |
| Linux | `app.ister.Player.flatpak` below |

### Fixes

- fix(ci): push an annotated release tag ([`65a1e93`](https://github.com/ister-app/player/commit/65a1e93))

### Other

- docs: refresh CLAUDE.md for server-side settings and new media kinds ([`4d23b1e`](https://github.com/ister-app/player/commit/4d23b1e))
- ci: release nightly from a green main ([`8c988d5`](https://github.com/ister-app/player/commit/8c988d5))

### Other changes

- Resume an audiobook where the listener actually left off ([`3f62660`](https://github.com/ister-app/player/commit/3f62660))
- Upgrade oidc to 2.0 and adapt to its breaking changes ([`5bb485e`](https://github.com/ister-app/player/commit/5bb485e))
- Keep playback settings on the server instead of on the device ([`d8fe7f4`](https://github.com/ister-app/player/commit/d8fe7f4))
- Count a saved reading location as book progress ([`0bbb13f`](https://github.com/ister-app/player/commit/0bbb13f))
- Make iPhone fullscreen consistently use the native player ([`be6a054`](https://github.com/ister-app/player/commit/be6a054))
- Fix white bars around video on iPad and iPhone Safari ([`2087081`](https://github.com/ister-app/player/commit/2087081))
- Let each podcast remember how its episodes are sorted ([`588ca4d`](https://github.com/ister-app/player/commit/588ca4d))
- Show book covers in their own portrait aspect ratio ([`0916f05`](https://github.com/ister-app/player/commit/0916f05))
- Resume audiobook chapters and podcast episodes where they left off ([`ce76e24`](https://github.com/ister-app/player/commit/ce76e24))
- Load more podcast episodes after the frame, not during build ([`5372f7a`](https://github.com/ister-app/player/commit/5372f7a))
- Ask how to read a book before starting it ([`22f0a1d`](https://github.com/ister-app/player/commit/22f0a1d))
- Add book and podcast library support ([`6d25e8c`](https://github.com/ister-app/player/commit/6d25e8c))
- Rate the playing track by its track id, not the queue-item id ([`0f7aacc`](https://github.com/ister-app/player/commit/0f7aacc))
- Show track star ratings inline and rate the playing track ([`d160018`](https://github.com/ister-app/player/commit/d160018))
- Hydrate the well-known cache before the first frame ([`b6f89d0`](https://github.com/ister-app/player/commit/b6f89d0))
- Share the full player UI between local playback and party-mode remote ([`a233e9d`](https://github.com/ister-app/player/commit/a233e9d))
- Serve web entrypoints with no-cache so new deploys are picked up ([`6ed7e78`](https://github.com/ister-app/player/commit/6ed7e78))
- Add party mode: remote control of active playback sessions ([`569cd74`](https://github.com/ister-app/player/commit/569cd74))
- Add per-user star ratings for movies, shows, episodes, albums and tracks ([`8130117`](https://github.com/ister-app/player/commit/8130117))
- Fetch cast as a separate paginated call ([`1afbc3b`](https://github.com/ister-app/player/commit/1afbc3b))
- Add a live server activity dashboard with a now-playing view ([`0d0d3f4`](https://github.com/ister-app/player/commit/0d0d3f4))
- Derive the music player accent via ColorScheme.fromImageProvider ([`aab391e`](https://github.com/ister-app/player/commit/aab391e))
- Keep video playback embedded on non-TV devices ([`9f17e5e`](https://github.com/ister-app/player/commit/9f17e5e))
- Polish skeleton loading on the show overview page ([`94cb10a`](https://github.com/ister-app/player/commit/94cb10a))
- Generalize the artist page into a person page ([`5841632`](https://github.com/ister-app/player/commit/5841632))
- Send streamSettings with play-queue progress updates ([`fa2aff5`](https://github.com/ister-app/player/commit/fa2aff5))
- Move library management actions into Server settings ([`1457fee`](https://github.com/ister-app/player/commit/1457fee))
- Sync GraphQL schema with server (Episode.number non-null) ([`d18b3f1`](https://github.com/ister-app/player/commit/d18b3f1))
- Enrich search, artist filmography, and music player UX ([`2d2f031`](https://github.com/ister-app/player/commit/2d2f031))
- Fix fullscreen re-entry from the embedded video tap target ([`17c20de`](https://github.com/ister-app/player/commit/17c20de))
- Play videos fullscreen, pausing on exit ([`43ecfe1`](https://github.com/ister-app/player/commit/43ecfe1))
- Use directional navigation mode on TV so the progress slider releases focus ([`3350a71`](https://github.com/ister-app/player/commit/3350a71))
- Use rail navigation on Android TV with reliable D-pad focus crossing ([`c0fbb5e`](https://github.com/ister-app/player/commit/c0fbb5e))
- Make D-pad focus visible on Android TV ([`21429af`](https://github.com/ister-app/player/commit/21429af))
- Add Android TV support: manifest, D-pad focus, remote controls ([`c84ceed`](https://github.com/ister-app/player/commit/c84ceed))
- Auto-skip unplayable tracks with a toast instead of stalling ([`ae3a28f`](https://github.com/ister-app/player/commit/ae3a28f))
- Support new GraphQL API: unified play queue, search, queue editing, shuffle ([`8cdcb0f`](https://github.com/ister-app/player/commit/8cdcb0f))
- Add cast/credits support and person-based artist pages ([`a93e5a2`](https://github.com/ister-app/player/commit/a93e5a2))
- Fix stale current-track state after switching tracks ([`fc6b27e`](https://github.com/ister-app/player/commit/fc6b27e))
- Fix mini player not showing on web ([`d8d91f6`](https://github.com/ister-app/player/commit/d8d91f6))
- Add video mini player, reusing the music mini bar ([`3f93ba1`](https://github.com/ister-app/player/commit/3f93ba1))
- Fix web build: dynamic dispatch for mpv setProperty calls ([`146ffad`](https://github.com/ister-app/player/commit/146ffad))
- Complete Android Auto support for music libraries ([`dfc4cc8`](https://github.com/ister-app/player/commit/dfc4cc8))
- Update CLAUDE.md with service architecture and gotchas ([`7864ff2`](https://github.com/ister-app/player/commit/7864ff2))
- Fix code review findings and add album art placeholders ([`e251fd4`](https://github.com/ister-app/player/commit/e251fd4))
- Update dependencies and Android toolchain ([`a0235be`](https://github.com/ister-app/player/commit/a0235be))
- Exclude build and vendored dirs from analysis ([`e0a9cb4`](https://github.com/ister-app/player/commit/e0a9cb4))
- Add music support: albums, artists and music player ([`d96a717`](https://github.com/ister-app/player/commit/d96a717))
- Fix library lazy loading ([`fca387a`](https://github.com/ister-app/player/commit/fca387a))
- Remove dynamic colour ([`2ed8af8`](https://github.com/ister-app/player/commit/2ed8af8))
- Set in web de default server ([`f49c904`](https://github.com/ister-app/player/commit/f49c904))
- Weg build wasm and without cdn ([`6851910`](https://github.com/ister-app/player/commit/6851910))
- Web version working ([`25909da`](https://github.com/ister-app/player/commit/25909da))
- Style change and library refresh fix ([`54d3c28`](https://github.com/ister-app/player/commit/54d3c28))
- Settings page with subpages ([`97f343d`](https://github.com/ister-app/player/commit/97f343d))
- Serverlist show server info ([`0cef45d`](https://github.com/ister-app/player/commit/0cef45d))
- Added support for more libraries and movies ([`4f26f6e`](https://github.com/ister-app/player/commit/4f26f6e))
- Dynamic colour added ([`59048eb`](https://github.com/ister-app/player/commit/59048eb))
- Multi server support and some bug fixes ([`eebe035`](https://github.com/ister-app/player/commit/eebe035))
- Update depedencies ([`6b48400`](https://github.com/ister-app/player/commit/6b48400))
- Update depedencies ([`7e0672c`](https://github.com/ister-app/player/commit/7e0672c))
- Github action flatpak ([`c6efe7b`](https://github.com/ister-app/player/commit/c6efe7b))
- Refactor playback with audio_service and MediaPlayerHandler Replace PlayQueue component with MediaPlayerHandler (BaseAudioHandler) for background audio support. Add ProgressSyncer for throttled watch progress updates and TrackSelector for automatic language selection. Add redirect to github.com/ister-app after successful OIDC login. ([`ef82d43`](https://github.com/ister-app/player/commit/ef82d43))
- Fix empty language field moveable ([`05a2d4f`](https://github.com/ister-app/player/commit/05a2d4f))
- Make list size of all items and the not loaded once as skelleton ([`de25574`](https://github.com/ister-app/player/commit/de25574))
- Feature added to set preferred language for the media ([`4d40d40`](https://github.com/ister-app/player/commit/4d40d40))
- Cancel playQueueSubscription when RecentCarouselView is disposed ([`ab3e950`](https://github.com/ister-app/player/commit/ab3e950))
- Feature blurhash added ([`5fea5e5`](https://github.com/ister-app/player/commit/5fea5e5))
- Close fullscreen video oncompleted ([`187a4ca`](https://github.com/ister-app/player/commit/187a4ca))
- Rollback depedency update ([`5f53e31`](https://github.com/ister-app/player/commit/5f53e31))
- Add server home screend add tab navigation and a library page ([`1566b82`](https://github.com/ister-app/player/commit/1566b82))
- Update depedencies ([`1279be8`](https://github.com/ister-app/player/commit/1279be8))
- Fix recreating playqueue when resizing screen ([`62e07eb`](https://github.com/ister-app/player/commit/62e07eb))
- Update depedencies ([`042bf72`](https://github.com/ister-app/player/commit/042bf72))
- Update depedencies ([`c70b402`](https://github.com/ister-app/player/commit/c70b402))
- Trigger refresh indicator with menu ([`94b8d39`](https://github.com/ister-app/player/commit/94b8d39))
- Dynamic load more tvshows and fix spinner ([`2ea815b`](https://github.com/ister-app/player/commit/2ea815b))
- Replaced CarouselView with ListView for horizontal ([`dca6a12`](https://github.com/ister-app/player/commit/dca6a12))
- Added refresh functionality in `ServerHomeContentPage` and handle empty views. ([`6e8125b`](https://github.com/ister-app/player/commit/6e8125b))
- Episode title ellipsis ([`787d1df`](https://github.com/ister-app/player/commit/787d1df))
- Show dialog with JSON info episode view ([`81cbe96`](https://github.com/ister-app/player/commit/81cbe96))
- Update depedencies ([`688dbdf`](https://github.com/ister-app/player/commit/688dbdf))
- Only show player if mediafile is present ([`4527e66`](https://github.com/ister-app/player/commit/4527e66))
- Only show player if episode query is completed ([`085b95d`](https://github.com/ister-app/player/commit/085b95d))
- Update playqueue current item correct ([`bae7764`](https://github.com/ister-app/player/commit/bae7764))
- Added logger ([`9380d31`](https://github.com/ister-app/player/commit/9380d31))
- - Scan library button - `localhost:8080` uses http - Show progress in recent Carousel - In next item of playqueue reuse playqueue ([`fd65cda`](https://github.com/ister-app/player/commit/fd65cda))
- Add github workflow and fix episode number ([`46fc1d8`](https://github.com/ister-app/player/commit/46fc1d8))
- basic functionality ([`14f1c5b`](https://github.com/ister-app/player/commit/14f1c5b))
- Initial commit ([`3c7b982`](https://github.com/ister-app/player/commit/3c7b982))

### Run

```sh
docker pull ghcr.io/ister-app/player:1.0.0
```

