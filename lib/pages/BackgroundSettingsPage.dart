import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:player/components/SettingsSection.dart';
import 'package:player/utils/background/BackgroundModeService.dart';

import '../l10n/app_localizations.dart';

/// Background mode: keep running behind a tray icon when the window closes,
/// and start at login. No server param on purpose — like the sleep timer this
/// is a property of the device, not of a server or user.
@RoutePage()
class BackgroundSettingsPage extends StatefulWidget {
  const BackgroundSettingsPage({super.key});

  @override
  State<BackgroundSettingsPage> createState() => _BackgroundSettingsPageState();
}

class _BackgroundSettingsPageState extends State<BackgroundSettingsPage> {
  BackgroundModeService get _service => BackgroundModeService.instance;

  /// Null until asked; only a *known* missing tray earns the hint.
  bool? _trayAvailable;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _service.trayAvailable().then((available) {
      if (mounted) setState(() => _trayAvailable = available);
    });
  }

  Future<void> _run(Future<void> Function() change) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await change();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _setAutostart(bool value) => _run(() async {
        final messenger = ScaffoldMessenger.of(context);
        final failed = AppLocalizations.of(context)!.backgroundAutostartFailed;
        if (!await _service.setAutostart(value)) {
          messenger.showSnackBar(SnackBar(content: Text(failed)));
        }
      });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(loc.backgroundSettings)),
      body: ListenableBuilder(
        listenable:
            Listenable.merge([_service.keepRunning, _service.autostart]),
        builder: (context, _) {
          final keepRunning = _service.keepRunning.value;
          return ListView(
            padding: const EdgeInsets.all(16.0),
            children: [
              SettingsIntro(loc.backgroundIntro),
              SettingsCard(children: [
                SwitchListTile(
                  key: const ValueKey('background-keep-running'),
                  secondary: const Icon(Icons.minimize_outlined),
                  title: Text(loc.backgroundKeepRunning),
                  subtitle: Text(loc.backgroundKeepRunningDescription),
                  value: keepRunning,
                  onChanged: _busy
                      ? null
                      : (value) => _run(() => _service.setKeepRunning(value)),
                ),
                SwitchListTile(
                  key: const ValueKey('background-autostart'),
                  secondary: const Icon(Icons.power_settings_new_outlined),
                  title: Text(loc.backgroundAutostart),
                  subtitle: Text(_service.autostartSupported
                      ? loc.backgroundAutostartDescription
                      : loc.backgroundAutostartUnsupported),
                  value: _service.autostart.value,
                  onChanged: _busy || !_service.autostartSupported
                      ? null
                      : _setAutostart,
                ),
              ]),
              if (keepRunning && _trayAvailable == false) ...[
                const SizedBox(height: 12),
                SettingsHint(loc.backgroundNoTrayHint,
                    key: const ValueKey('background-no-tray-hint')),
              ],
              const SizedBox(height: 16),
              SettingsCard(children: [
                ListTile(
                  key: const ValueKey('background-quit'),
                  leading: const Icon(Icons.logout_outlined),
                  title: Text(loc.backgroundQuit),
                  subtitle: Text(loc.backgroundQuitDescription),
                  onTap: _service.quit,
                ),
              ]),
            ],
          );
        },
      ),
    );
  }
}
