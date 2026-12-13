import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:player/utils/PlatformService.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Whether this build can keep running without a window: the desktops, but not
/// a gamescope session (SteamOS game mode has no tray and no window to close).
bool get kBackgroundModeSupported =>
    !kIsWeb &&
    (Platform.isLinux || Platform.isWindows || Platform.isMacOS) &&
    !PlatformService.isGamescopeSession;

/// The command-line flag the autostart entry passes: start without showing the
/// window. The Linux and Windows runners read it too (they are what shows the
/// window), so keep the three in step.
const kBackgroundArgument = '--background';

/// Background-mode settings. Local to this device and app-wide (not per
/// server): whether a computer should stay reachable as a playback target is
/// a property of that computer.
class BackgroundPreferences {
  static const _kKeepRunning = 'background_keep_running';
  static const _kAutostart = 'background_autostart';
  // A getter, not a field: the instance binds to the platform store it was
  // created on, and tests swap that store between cases.
  static SharedPreferencesAsync get _prefs => SharedPreferencesAsync();

  /// Closing the window hides it to the tray instead of quitting.
  static Future<bool> getKeepRunning() async =>
      await _prefs.getBool(_kKeepRunning) ?? false;

  static Future<void> setKeepRunning(bool value) =>
      _prefs.setBool(_kKeepRunning, value);

  /// Start (hidden) when the user logs in. The operating system holds the
  /// actual registration; this is what the user asked for, so a registration
  /// that got lost (a moved Windows folder) can be put back.
  static Future<bool> getAutostart() async =>
      await _prefs.getBool(_kAutostart) ?? false;

  static Future<void> setAutostart(bool value) =>
      _prefs.setBool(_kAutostart, value);
}
