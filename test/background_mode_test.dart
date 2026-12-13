import 'package:dbus/dbus.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:player/l10n/app_localizations.dart';
import 'package:player/pages/BackgroundSettingsPage.dart';
import 'package:player/utils/background/AutostartService.dart';
import 'package:player/utils/background/BackgroundModeService.dart';
import 'package:player/utils/background/BackgroundPreferences.dart';
import 'package:player/utils/background/DesktopShell.dart';
import 'package:player/utils/background/HeadlessPresence.dart';
import 'package:player/utils/background/native_desktop_io.dart'
    show PortalAutostartBackend;
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

/// Background mode: close-to-tray, the hidden start, start-at-login and the
/// headless device registration — the rules, with the windowing system, the
/// player and the servers faked.
///
/// Widgets are found by [ValueKey], never by label: this machine runs `nl`
/// and CI runs `en`.
class _FakeShell implements DesktopShell {
  bool visible = true;
  bool trayShown = false;
  bool hasTray = true;
  bool quitCalled = false;
  int showCalls = 0;
  bool Function()? onClose;
  void Function()? trayOpen, trayPlayPause, trayQuit;
  void Function(List<String>)? secondInstance;

  /// What the window system does when the user closes the window.
  void userClosesWindow() {
    if (!(onClose?.call() ?? false)) quitCalled = true;
  }

  @override
  bool acquireSingleInstance(List<String> arguments,
      {required void Function(List<String> arguments) onSecondInstance}) {
    secondInstance = onSecondInstance;
    return true;
  }

  @override
  bool get windowVisible => visible;

  @override
  void showWindow() {
    visible = true;
    showCalls++;
  }

  @override
  void hideWindow() => visible = false;

  @override
  void listenForClose(bool Function() onCloseRequested) =>
      onClose = onCloseRequested;

  @override
  void showTray(TrayLabels labels,
      {required void Function() onOpen,
      required void Function() onPlayPause,
      required void Function() onQuit}) {
    trayShown = true;
    trayOpen = onOpen;
    trayPlayPause = onPlayPause;
    trayQuit = onQuit;
  }

  @override
  void removeTray() => trayShown = false;

  @override
  Future<bool> trayAvailable() async => hasTray;

  @override
  void quit() => quitCalled = true;
}

class _FakePlayback implements BackgroundPlayback {
  @override
  bool videoOnScreen = false;
  int pauses = 0, toggles = 0, stops = 0;
  VoidCallback? videoNeedsWindow;

  @override
  Future<void> pause() async => pauses++;

  @override
  Future<void> togglePlayPause() async => toggles++;

  @override
  Future<void> stop() async => stops++;

  @override
  void onVideoNeedsWindow(VoidCallback callback) => videoNeedsWindow = callback;
}

class _FakeAutostartBackend implements AutostartBackend {
  @override
  bool supported = true;
  bool accepts = true;
  final List<bool> calls = [];

  @override
  Future<bool> setEnabled(bool enabled) async {
    calls.add(enabled);
    return accepts;
  }
}

const _labels = TrayLabels(
    tooltip: 'Ister', open: 'open', playPause: 'play', quit: 'quit');

void main() {
  late _FakeShell shell;
  late _FakePlayback playback;
  late _FakeAutostartBackend backend;
  late List<String> presenceStarts;
  var repaints = 0;
  late HeadlessPresence presence;

  BackgroundModeService build() => BackgroundModeService(
        shell: shell,
        autostart: AutostartService(backend),
        presence: presence,
        playback: playback,
        labels: () => _labels,
        repaint: () => repaints++,
      );

  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    shell = _FakeShell();
    playback = _FakePlayback();
    backend = _FakeAutostartBackend();
    presenceStarts = [];
    repaints = 0;
    presence = HeadlessPresence(
      servers: () async => ['one', 'two'],
      waitForToken: (server) async => 'token',
      connect: (server) async {
        presenceStarts.add(server);
        return true;
      },
    );
  });

  group('close to tray', () {
    test('off: closing the window quits, no tray, nobody is announced',
        () async {
      final service = build();
      await service.ensureStarted(const []);
      await pumpEventQueue();

      expect(shell.trayShown, isFalse);
      expect(presenceStarts, isEmpty);
      shell.userClosesWindow();
      expect(shell.quitCalled, isTrue);
    });

    test('on: closing hides the window and audio keeps playing', () async {
      await BackgroundPreferences.setKeepRunning(true);
      final service = build();
      await service.ensureStarted(const []);
      await pumpEventQueue();

      expect(shell.trayShown, isTrue);
      expect(presenceStarts, unorderedEquals(['one', 'two']));

      shell.userClosesWindow();
      expect(shell.quitCalled, isFalse);
      expect(shell.visible, isFalse);
      expect(playback.pauses, 0);

      shell.trayOpen!();
      expect(shell.visible, isTrue);
      // A window back from hidden draws nothing by itself (it stayed black
      // until a resize on a Steam Deck); showing it has to ask for a frame.
      expect(repaints, 1);
    });

    test('on: a video on screen is paused when the window goes away',
        () async {
      await BackgroundPreferences.setKeepRunning(true);
      await build().ensureStarted(const []);
      playback.videoOnScreen = true;

      shell.userClosesWindow();
      expect(playback.pauses, 1);
      expect(shell.visible, isFalse);
    });

    test('a remotely started video brings the hidden window back', () async {
      await BackgroundPreferences.setKeepRunning(true);
      await build().ensureStarted(const []);
      shell.userClosesWindow();

      playback.videoNeedsWindow!();
      expect(shell.visible, isTrue);
    });

    test('the tray menu steers playback and really quits', () async {
      await BackgroundPreferences.setKeepRunning(true);
      await build().ensureStarted(const []);

      shell.trayPlayPause!();
      expect(playback.toggles, 1);

      shell.trayQuit!();
      await pumpEventQueue();
      expect(playback.stops, 1);
      expect(shell.quitCalled, isTrue);
    });
  });

  group('hidden start', () {
    test('--background with background mode on leaves the window hidden',
        () async {
      await BackgroundPreferences.setKeepRunning(true);
      shell.visible = false;
      await build().ensureStarted(const [kBackgroundArgument]);

      expect(shell.showCalls, 0);
      expect(shell.trayShown, isTrue);
    });

    test('--background with background mode off shows the window', () async {
      // A login entry that outlived the setting must not leave an app
      // running that nobody can find.
      shell.visible = false;
      await build().ensureStarted(const [kBackgroundArgument]);

      expect(shell.visible, isTrue);
    });

    test('a second launch shows the window, a second --background does not',
        () async {
      await BackgroundPreferences.setKeepRunning(true);
      final service = build();
      expect(service.acquireSingleInstance(const []), isTrue);
      await service.ensureStarted(const []);
      shell.userClosesWindow();

      shell.secondInstance!(const [kBackgroundArgument]);
      expect(shell.visible, isFalse);
      shell.secondInstance!(const []);
      expect(shell.visible, isTrue);
    });
  });

  group('settings', () {
    test('start at login switches background mode on with it', () async {
      final service = build();
      await service.ensureStarted(const []);

      expect(await service.setAutostart(true), isTrue);
      expect(backend.calls, [true]);
      expect(service.keepRunning.value, isTrue);
      expect(await BackgroundPreferences.getAutostart(), isTrue);
      expect(shell.trayShown, isTrue);
    });

    test('a refused registration changes nothing', () async {
      backend.accepts = false;
      final service = build();
      await service.ensureStarted(const []);

      expect(await service.setAutostart(true), isFalse);
      expect(service.autostart.value, isFalse);
      expect(service.keepRunning.value, isFalse);
      expect(await BackgroundPreferences.getAutostart(), isFalse);
    });

    test('switching background mode off takes start at login with it',
        () async {
      final service = build();
      await service.ensureStarted(const []);
      await service.setAutostart(true);

      await service.setKeepRunning(false);
      expect(backend.calls, [true, false]);
      expect(service.autostart.value, isFalse);
      expect(shell.trayShown, isFalse);
    });

    test('the login entry is rewritten on every start while it is on',
        () async {
      await BackgroundPreferences.setKeepRunning(true);
      await BackgroundPreferences.setAutostart(true);
      await build().ensureStarted(const []);
      await pumpEventQueue();

      expect(backend.calls, [true]);
    });

    test('the Flatpak portal is asked for the hidden start', () {
      final on = PortalAutostartBackend.requestOptions(true, token: 't');
      expect(on['autostart'], const DBusBoolean(true));
      expect(on['commandline'], DBusArray.string(['ister', '--background']));
      expect(on['handle_token'], const DBusString('t'));
      expect(PortalAutostartBackend.requestOptions(false, token: 't')['autostart'],
          const DBusBoolean(false));
    });
  });

  group('headless presence', () {
    test('retries a server that is not reachable yet', () async {
      var attempts = 0;
      final presence = HeadlessPresence(
        servers: () async => ['one'],
        waitForToken: (server) async => 'token',
        connect: (server) async => ++attempts >= 3,
        retryDelays: const [Duration(milliseconds: 1)],
      );
      await presence.start();
      await Future<void>.delayed(const Duration(milliseconds: 100));

      expect(attempts, 3);
      expect(presence.isRunning('one'), isFalse);
    });

    test('announces nothing without a stored login, and stops when told',
        () async {
      var connects = 0;
      var tokenAsks = 0;
      final presence = HeadlessPresence(
        servers: () async => ['one'],
        waitForToken: (server) async {
          tokenAsks++;
          return null;
        },
        connect: (server) async {
          connects++;
          return true;
        },
        retryDelays: const [Duration(milliseconds: 1)],
      );
      await presence.start();
      await Future<void>.delayed(const Duration(milliseconds: 50));
      presence.stop();
      await Future<void>.delayed(const Duration(milliseconds: 20));

      expect(connects, 0);
      expect(tokenAsks, greaterThan(1));
      expect(presence.isRunning('one'), isFalse);
    });

    test('gives up on a server that was removed', () async {
      var servers = ['one'];
      var connects = 0;
      final presence = HeadlessPresence(
        servers: () async => servers,
        waitForToken: (server) async => 'token',
        connect: (server) async {
          connects++;
          servers = [];
          return false;
        },
        retryDelays: const [Duration(milliseconds: 1)],
      );
      await presence.start();
      await Future<void>.delayed(const Duration(milliseconds: 50));

      expect(connects, 1);
      expect(presence.isRunning('one'), isFalse);
    });
  });

  group('settings page', () {
    late BackgroundModeService previous;

    setUp(() => previous = BackgroundModeService.instance);
    tearDown(() => BackgroundModeService.instance = previous);

    Future<BackgroundModeService> pump(WidgetTester tester) async {
      final service = build();
      await service.ensureStarted(const []);
      BackgroundModeService.instance = service;
      await tester.pumpWidget(const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: BackgroundSettingsPage(),
      ));
      await tester.pumpAndSettle();
      return service;
    }

    testWidgets('the switches drive the service', (tester) async {
      final service = await pump(tester);

      await tester.tap(find.byKey(const ValueKey('background-autostart')));
      await tester.pumpAndSettle();
      expect(service.autostart.value, isTrue);
      expect(service.keepRunning.value, isTrue);
      expect(
          tester
              .widget<SwitchListTile>(
                  find.byKey(const ValueKey('background-keep-running')))
              .value,
          isTrue);

      await tester.tap(find.byKey(const ValueKey('background-keep-running')));
      await tester.pumpAndSettle();
      expect(service.keepRunning.value, isFalse);
      expect(service.autostart.value, isFalse);
    });

    testWidgets('a desktop without a tray gets the way back explained',
        (tester) async {
      shell.hasTray = false;
      final service = await pump(tester);
      const hint = ValueKey('background-no-tray-hint');
      // Only once it matters: with background mode off nothing is hidden.
      expect(find.byKey(hint), findsNothing);

      await service.setKeepRunning(true);
      await tester.pumpAndSettle();
      expect(find.byKey(hint), findsOneWidget);
    });

    testWidgets('start at login is disabled where the system has none',
        (tester) async {
      backend.supported = false;
      await pump(tester);

      expect(
          tester
              .widget<SwitchListTile>(
                  find.byKey(const ValueKey('background-autostart')))
              .onChanged,
          isNull);
    });

    testWidgets('quit ends the app', (tester) async {
      await pump(tester);
      await tester.tap(find.byKey(const ValueKey('background-quit')));
      await tester.pumpAndSettle();
      expect(shell.quitCalled, isTrue);
    });
  });
}
