import 'dart:async';
import 'dart:ui' show Locale, PlatformDispatcher;

import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
import 'package:player/l10n/app_localizations.dart';
import 'package:player/utils/DeviceService.dart';
import 'package:player/utils/LoggerService.dart';
import 'package:player/utils/MediaPlayerHandler.dart';
import 'package:player/utils/ServerStore.dart';

import 'AutostartService.dart';
import 'BackgroundPreferences.dart';
import 'DesktopShell.dart';
import 'HeadlessPresence.dart';
import 'native_desktop_stub.dart'
    if (dart.library.io) 'native_desktop_io.dart';

/// Keeps the app alive without its window, so this computer stays a "play
/// on" / handoff / listen-along target: closing the window hides it to a tray
/// icon, and an autostart launch (`--background`) never shows it.
///
/// Desktop only ([kBackgroundModeSupported]). Everything that touches the
/// windowing system goes through [DesktopShell]; the playback side through
/// the two callbacks, so the rules here are testable without either.
class BackgroundModeService {
  BackgroundModeService({
    DesktopShell? shell,
    AutostartService? autostart,
    HeadlessPresence? presence,
    BackgroundPlayback? playback,
    TrayLabels Function()? labels,
    VoidCallback? repaint,
  })  : _repaint = repaint ?? _forceFrames,
        _shell = shell ?? createDesktopShell(),
        _autostartOverride = autostart,
        _presence = presence ?? HeadlessPresence.instance,
        _playback = playback ?? const HandlerBackgroundPlayback(),
        _labels = labels ?? _localizedLabels;

  static BackgroundModeService instance = BackgroundModeService();

  final DesktopShell _shell;
  final AutostartService? _autostartOverride;
  final HeadlessPresence _presence;
  final BackgroundPlayback _playback;
  final TrayLabels Function() _labels;
  final VoidCallback _repaint;

  AutostartService get _autostart =>
      _autostartOverride ?? AutostartService.instance;

  /// Whether closing the window hides it instead of quitting.
  final ValueNotifier<bool> keepRunning = ValueNotifier(false);

  /// Whether the app is registered to start at login.
  final ValueNotifier<bool> autostart = ValueNotifier(false);

  bool get autostartSupported => _autostart.supported;

  bool _started = false;

  /// Takes the single-instance lock. False: another instance is running and
  /// has been asked to show its window; this process should exit. With a
  /// hidden window that is the user's only way back on a desktop without a
  /// tray, so the lock is taken whether or not background mode is on.
  bool acquireSingleInstance(List<String> arguments) =>
      _shell.acquireSingleInstance(arguments, onSecondInstance: (arguments) {
        // The autostart entry firing while the app already runs (a session
        // restore that also restarted it) must not pop the window up.
        if (!arguments.contains(kBackgroundArgument)) showWindow();
      });

  /// Loads the settings and applies them. [arguments] are the process's
  /// command-line arguments: with `--background` the Linux and Windows
  /// runners did not show the window (they decide before Dart runs). macOS
  /// cannot pass an argument to a login item; its runner hides the window of
  /// a login launch, which is all there is to go by.
  Future<void> ensureStarted(List<String> arguments,
      {bool? startedHidden}) async {
    if (_started) return;
    _started = true;
    startedHidden ??= arguments.contains(kBackgroundArgument) ||
        (defaultTargetPlatform == TargetPlatform.macOS && !_shell.windowVisible);
    keepRunning.value = await BackgroundPreferences.getKeepRunning();
    autostart.value = await BackgroundPreferences.getAutostart();

    _shell.listenForClose(_onCloseRequested);
    _playback.onVideoNeedsWindow(() {
      // A film started from another device is of no use behind a tray icon.
      if (!_shell.windowVisible) showWindow();
    });

    if (keepRunning.value) {
      _showTray();
      unawaited(_presence.start());
    }
    // A hidden start without background mode would be an app nobody can
    // find: the setting was switched off but a stale login entry remained.
    if (startedHidden && !keepRunning.value) showWindow();
    unawaited(_autostart.refresh());
  }

  Future<void> setKeepRunning(bool value) async {
    await BackgroundPreferences.setKeepRunning(value);
    keepRunning.value = value;
    if (value) {
      _showTray();
      unawaited(_presence.start());
    } else {
      _shell.removeTray();
      _presence.stop();
      // Starting at login without staying in the background would open a
      // window at every login; the two only make sense together.
      if (autostart.value) await setAutostart(false);
    }
  }

  /// False when the system refused the registration; the switch stays put.
  Future<bool> setAutostart(bool value) async {
    final ok = await _autostart.setEnabled(value);
    if (!ok) return false;
    autostart.value = value;
    if (value && !keepRunning.value) await setKeepRunning(true);
    return true;
  }

  Future<bool> trayAvailable() => _shell.trayAvailable();

  void showWindow() {
    _shell.showWindow();
    _repaint();
  }

  /// A window that comes back from hidden has a fresh surface and nothing
  /// that draws on it: the UI did not change while it was away, so Flutter
  /// has no frame pending, and the window stayed black until a resize forced
  /// one. Forced frames are produced even while the app counts as hidden.
  /// Repeated, because the surface is only there once the compositor has
  /// mapped the window, which is after `show()` returns.
  static void _forceFrames() {
    void frame() => SchedulerBinding.instance.scheduleForcedFrame();
    frame();
    for (final ms in const [100, 400, 1000]) {
      Timer(Duration(milliseconds: ms), frame);
    }
  }

  /// Ends the app for real — the tray's and the settings page's "Quit".
  Future<void> quit() async {
    LoggerService().logger.i('Quitting from background mode');
    try {
      // Flushes the watch progress; the servers drop the device on their own
      // once its pings stop.
      await _playback.stop().timeout(const Duration(seconds: 5));
      for (final server in await ServerStore.list()) {
        DeviceService.instance.stopFor(server);
      }
    } catch (e) {
      LoggerService().logger.w('quit: could not stop cleanly: $e');
    }
    _shell.quit();
  }

  bool _onCloseRequested() {
    if (!keepRunning.value) return false;
    // A video nobody can see should not keep playing; audio is the point.
    if (_playback.videoOnScreen) unawaited(_playback.pause());
    _shell.hideWindow();
    return true;
  }

  void _showTray() => _shell.showTray(
        _labels(),
        onOpen: showWindow,
        onPlayPause: () => unawaited(_playback.togglePlayPause()),
        onQuit: () => unawaited(quit()),
      );

  static TrayLabels _localizedLabels() {
    final loc = _lookup();
    return TrayLabels(
      tooltip: 'Ister',
      open: loc.trayOpen,
      playPause: loc.trayPlayPause,
      quit: loc.trayQuit,
    );
  }

  static AppLocalizations _lookup() {
    try {
      return lookupAppLocalizations(PlatformDispatcher.instance.locale);
    } catch (_) {
      return lookupAppLocalizations(const Locale('en'));
    }
  }
}

/// The slice of playback that background mode steers.
abstract class BackgroundPlayback {
  /// A movie/episode page is mounted, i.e. the picture is what is playing.
  bool get videoOnScreen;
  Future<void> pause();
  Future<void> togglePlayPause();
  Future<void> stop();

  /// [callback] runs when playback wants a video page on screen.
  void onVideoNeedsWindow(VoidCallback callback);
}

class HandlerBackgroundPlayback implements BackgroundPlayback {
  const HandlerBackgroundPlayback();

  MediaPlayerHandler get _handler => MediaPlayerHandler.instance;

  @override
  bool get videoOnScreen => _handler.videoPageOpen.value > 0;

  @override
  Future<void> pause() => _handler.pause();

  @override
  Future<void> togglePlayPause() => _handler.playbackState.value.playing
      ? _handler.pause()
      : _handler.play();

  @override
  Future<void> stop() => _handler.stop();

  @override
  void onVideoNeedsWindow(VoidCallback callback) =>
      _handler.openVideoPageRequest.addListener(callback);
}
