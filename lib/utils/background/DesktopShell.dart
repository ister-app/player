/// The labels of the tray menu, resolved by the caller (the tray lives
/// outside the widget tree and has no `BuildContext`).
class TrayLabels {
  const TrayLabels({
    required this.tooltip,
    required this.open,
    required this.playPause,
    required this.quit,
  });

  final String tooltip;
  final String open;
  final String playPause;
  final String quit;
}

/// What background mode needs from the desktop: the app's one window, a tray
/// icon and the single-instance lock. A seam, because all of it is FFI into
/// the windowing system and none of it exists under `flutter test`.
abstract class DesktopShell {
  /// Takes the single-instance lock. False means another instance holds it
  /// and has been told about this launch — the caller should exit.
  bool acquireSingleInstance(List<String> arguments,
      {required void Function(List<String> arguments) onSecondInstance});

  bool get windowVisible;
  void showWindow();
  void hideWindow();

  /// [onCloseRequested] returns true when it dealt with the request (the
  /// window stays); false lets the window close and the app quit.
  void listenForClose(bool Function() onCloseRequested);

  /// Shows the tray icon, or replaces its menu.
  void showTray(
    TrayLabels labels, {
    required void Function() onOpen,
    required void Function() onPlayPause,
    required void Function() onQuit,
  });
  void removeTray();

  /// Whether a tray icon can be seen at all. On Linux that takes a
  /// StatusNotifierItem host, which GNOME only has with an extension.
  Future<bool> trayAvailable();

  /// Ends the process for real.
  void quit();
}

