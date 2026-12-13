import 'package:player/utils/LoggerService.dart';

import 'BackgroundPreferences.dart';
import 'native_desktop_stub.dart'
    if (dart.library.io) 'native_desktop_io.dart';

/// The operating system's "start this app when I log in" registration.
abstract class AutostartBackend {
  /// False where it cannot be offered at all (macOS before 13).
  bool get supported;

  /// Registers or removes the login entry; false when the system refused.
  Future<bool> setEnabled(bool enabled);
}

/// Start-at-login, behind one seam so the settings page and the tests do not
/// care which of the mechanisms is in play.
class AutostartService {
  AutostartService(this.backend);

  static AutostartService? _instance;
  static AutostartService get instance =>
      _instance ??= AutostartService(createAutostartBackend());

  final AutostartBackend backend;

  bool get supported => backend.supported;

  /// Applies the user's choice and remembers it only when the system took it.
  Future<bool> setEnabled(bool enabled) async {
    final ok = await _apply(enabled);
    if (ok) await BackgroundPreferences.setAutostart(enabled);
    return ok;
  }

  /// Re-registers on every start while the option is on. The Windows release
  /// is a zip the user may move, and a Flatpak update may change the command;
  /// the entry would silently point at nothing otherwise.
  Future<void> refresh() async {
    if (!supported) return;
    if (await BackgroundPreferences.getAutostart()) await _apply(true);
  }

  Future<bool> _apply(bool enabled) async {
    if (!supported) return false;
    try {
      return await backend.setEnabled(enabled);
    } catch (e) {
      LoggerService().logger.w('autostart ${enabled ? 'on' : 'off'} failed: $e');
      return false;
    }
  }
}
