import 'dart:async';
import 'dart:io';

import 'package:dbus/dbus.dart';
import 'package:nativeapi/nativeapi.dart' as nativeapi;
import 'package:nativeapi_flutter/nativeapi_flutter.dart' show ImageAsset;
import 'package:player/utils/LoggerService.dart';

import 'AutostartService.dart';
import 'BackgroundPreferences.dart';
import 'DesktopShell.dart';

// The FFI half of background mode. Only ever imported through the
// conditional import next to `native_desktop_stub.dart`: nativeapi is
// `dart:ffi`, which a web build cannot compile.

DesktopShell createDesktopShell() => NativeDesktopShell();

AutostartBackend createAutostartBackend() {
  if (Platform.isLinux && Platform.environment.containsKey('FLATPAK_ID')) {
    return PortalAutostartBackend();
  }
  return NativeAutostartBackend();
}

class NativeDesktopShell implements DesktopShell {
  static const _instanceId = 'app.ister.Player';

  nativeapi.Window? _boundWindow;
  nativeapi.TrayIcon? _tray;
  // Kept referenced: the menu and its items are native objects that are
  // released when their Dart wrappers are collected.
  // ignore: unused_field
  nativeapi.Menu? _menu;
  // ignore: unused_field
  List<nativeapi.MenuItem> _items = const [];
  bool Function()? _onCloseRequested;
  bool _closeListenerAttached = false;

  /// The app's window. Looked up lazily and again until found: at the top of
  /// `main` a window that the runner has not shown yet may not be known to
  /// the toolkit (on Windows "current" means active, which a hidden one is
  /// not — there the application's primary window is the fallback).
  nativeapi.Window? get _window {
    final bound = _boundWindow;
    if (bound != null) return bound;
    final found = nativeapi.WindowManager.instance.getCurrent() ??
        nativeapi.Application.instance.getPrimaryWindow() ??
        nativeapi.WindowManager.instance.getAll().firstOrNull;
    if (found != null) {
      _boundWindow = found;
      _attachCloseListener(found);
    }
    return found;
  }

  @override
  bool acquireSingleInstance(List<String> arguments,
      {required void Function(List<String> arguments) onSecondInstance}) {
    final app = nativeapi.Application.instance;
    if (!app.requestSingleInstanceLock(_instanceId, arguments)) return false;
    app.addListener((event) {
      if (event is nativeapi.ApplicationSecondInstanceEvent) {
        onSecondInstance(event.arguments);
      }
    });
    return true;
  }

  @override
  bool get windowVisible => _window?.isVisible ?? true;

  @override
  void showWindow() {
    final window = _window;
    if (window == null) return;
    if (window.isMinimized) window.restore();
    window.show();
    window.focus();
  }

  @override
  void hideWindow() => _window?.hide();

  @override
  void listenForClose(bool Function() onCloseRequested) {
    _onCloseRequested = onCloseRequested;
    final window = _window;
    if (window != null) {
      // Idempotent; the lookup may have found the window before there was a
      // callback to attach.
      _attachCloseListener(window);
      return;
    }
    // Not there yet (Windows, before the first frame): keep looking, or a
    // close before anything else touched the window would quit the app.
    var attempts = 0;
    Timer.periodic(const Duration(milliseconds: 500), (timer) {
      final found = _window;
      if (found != null) _attachCloseListener(found);
      if (found != null || ++attempts >= 60) timer.cancel();
    });
  }

  void _attachCloseListener(nativeapi.Window window) {
    if (_closeListenerAttached || _onCloseRequested == null) return;
    _closeListenerAttached = true;
    window.addListener((event) {
      if (event is! nativeapi.WindowCloseRequestedEvent) return;
      if (_onCloseRequested?.call() ?? false) event.request.cancel();
    });
  }

  @override
  void showTray(
    TrayLabels labels, {
    required void Function() onOpen,
    required void Function() onPlayPause,
    required void Function() onQuit,
  }) {
    var tray = _tray;
    if (tray == null) {
      tray = nativeapi.TrayIcon.create();
      if (tray == null) {
        LoggerService().logger.w('no tray icon: the platform refused one');
        return;
      }
      tray.icon = ImageAsset.fromAsset('assets/tray_icon.png');
      tray.addListener((event) {
        // Linux panels only ever open the menu; a click reaches us on
        // Windows and macOS.
        if (event is nativeapi.TrayIconClickedEvent ||
            event is nativeapi.TrayIconDoubleClickedEvent) {
          onOpen();
        }
      });
      _tray = tray;
    }
    tray.setTooltip(labels.tooltip);

    final menu = nativeapi.Menu.create();
    if (menu == null) return;
    final items = <nativeapi.MenuItem>[];
    void add(String label, void Function() onClick) {
      final item = nativeapi.MenuItem.createWithLabelAndType(
          label, nativeapi.MenuItemType.normal);
      if (item == null) return;
      item.addListener((event) {
        if (event is nativeapi.MenuItemClickedEvent) onClick();
      });
      menu.addItem(item);
      items.add(item);
    }

    add(labels.open, onOpen);
    add(labels.playPause, onPlayPause);
    menu.addSeparator();
    add(labels.quit, onQuit);
    tray.setContextMenu(menu);
    // The default trigger is "none"; on Linux the panel shows the exported
    // menu itself and needs a trigger to export it at all.
    tray.setContextMenuTrigger(Platform.isLinux
        ? nativeapi.ContextMenuTrigger.clicked
        : nativeapi.ContextMenuTrigger.rightClicked);
    tray.setVisible(true);
    _menu = menu;
    _items = items;
  }

  @override
  void removeTray() {
    _tray?.setVisible(false);
    _tray?.dispose();
    _tray = null;
    _menu = null;
    _items = const [];
  }

  @override
  Future<bool> trayAvailable() async {
    if (!Platform.isLinux) return true;
    final client = DBusClient.session();
    try {
      return await client
          .nameHasOwner('org.kde.StatusNotifierWatcher')
          .timeout(const Duration(seconds: 5));
    } catch (_) {
      // Cannot tell: do not warn about a tray that may well be there.
      return true;
    } finally {
      unawaited(client.close());
    }
  }

  @override
  void quit() {
    removeTray();
    nativeapi.Application.instance.releaseSingleInstanceLock();
    exit(0);
  }
}

/// Everything but the Flatpak: an XDG autostart `.desktop` file on Linux, the
/// `Run` registry key on Windows and `SMAppService` on macOS, all through
/// nativeapi.
class NativeAutostartBackend implements AutostartBackend {
  nativeapi.LaunchAtLogin? _entry;

  nativeapi.LaunchAtLogin? get _launchAtLogin {
    final existing = _entry;
    if (existing != null) return existing;
    final entry = nativeapi.LaunchAtLogin.createWithIdAndDisplayName(
        'app.ister.Player', 'Ister Player');
    // macOS registers the app bundle itself and cannot pass arguments; there
    // the runner recognises a login launch (AppDelegate.swift).
    if (entry != null && !Platform.isMacOS) {
      entry.setProgram(Platform.resolvedExecutable, [kBackgroundArgument]);
    }
    return _entry = entry;
  }

  @override
  bool get supported => nativeapi.LaunchAtLogin.isSupported();

  @override
  Future<bool> setEnabled(bool enabled) async {
    final entry = _launchAtLogin;
    if (entry == null) return false;
    return enabled ? entry.enable() : entry.disable();
  }
}

/// Inside a Flatpak the sandbox has no `~/.config/autostart` and the binary's
/// path means nothing to the host, so the Background portal writes the entry.
/// It also lists the app under GNOME's "Background Apps", which is the only
/// visible trace of a hidden window on a desktop without a tray.
class PortalAutostartBackend implements AutostartBackend {
  PortalAutostartBackend({DBusClient Function()? connect})
      : _connect = connect ?? DBusClient.session;

  final DBusClient Function() _connect;

  /// The command the portal stores, relative to the Flatpak (`command: ister`
  /// in the manifest).
  static const commandLine = ['ister', kBackgroundArgument];

  @override
  bool get supported => true;

  @override
  Future<bool> setEnabled(bool enabled) async {
    final client = _connect();
    try {
      final portal = DBusRemoteObject(client,
          name: 'org.freedesktop.portal.Desktop',
          path: DBusObjectPath('/org/freedesktop/portal/desktop'));
      // The answer arrives as a Response signal on a request object whose
      // path follows from our bus name and the token we pick. Listening
      // before the call closes the race with a portal that answers at once.
      await client.ping();
      final sender = client.uniqueName.substring(1).replaceAll('.', '_');
      final token = 'ister${DateTime.now().microsecondsSinceEpoch}';
      final request = DBusRemoteObject(client,
          name: 'org.freedesktop.portal.Desktop',
          path: DBusObjectPath(
              '/org/freedesktop/portal/desktop/request/$sender/$token'));
      final response = DBusRemoteObjectSignalStream(
              object: request,
              interface: 'org.freedesktop.portal.Request',
              name: 'Response')
          .first
          .timeout(const Duration(seconds: 30));
      await portal.callMethod(
        'org.freedesktop.portal.Background',
        'RequestBackground',
        [
          const DBusString(''),
          DBusDict.stringVariant(requestOptions(enabled, token: token)),
        ],
        replySignature: DBusSignature('o'),
      );
      // 0 = granted, anything else = the user or the desktop refused.
      return (await response).values.first.asUint32() == 0;
    } finally {
      await client.close();
    }
  }

  /// The `a{sv}` options of `RequestBackground`.
  static Map<String, DBusValue> requestOptions(bool enabled,
          {required String token}) =>
      {
        'handle_token': DBusString(token),
        'autostart': DBusBoolean(enabled),
        'commandline': DBusArray.string(commandLine),
        'dbus-activatable': const DBusBoolean(false),
      };
}
