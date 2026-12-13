import 'AutostartService.dart';
import 'DesktopShell.dart';

// Web: there is no window to hide and no login to start at. Never called —
// `kBackgroundModeSupported` is false — but the names have to resolve.

DesktopShell createDesktopShell() =>
    throw UnsupportedError('background mode is desktop only');

AutostartBackend createAutostartBackend() => const _NoAutostart();

class _NoAutostart implements AutostartBackend {
  const _NoAutostart();

  @override
  bool get supported => false;

  @override
  Future<bool> setEnabled(bool enabled) async => false;
}
