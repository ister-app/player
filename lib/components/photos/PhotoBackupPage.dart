import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:player/utils/photos/PhotoBackupService.dart';
import 'package:player/utils/photos/backup/DevicePhotoLibrary.dart';

import 'PhotoUi.dart';

/// The settings and the state of this device's camera-roll backup: on or off,
/// which albums, under which conditions, how far it is — and "free up space",
/// which removes from the phone what the server verifiably has.
class PhotoBackupPage extends StatefulWidget {
  const PhotoBackupPage({super.key, required this.serverName, this.service});

  final String serverName;
  final PhotoBackupService? service;

  @override
  State<PhotoBackupPage> createState() => _PhotoBackupPageState();
}

class _PhotoBackupPageState extends State<PhotoBackupPage> {
  late final PhotoBackupService _service = widget.service ?? PhotoBackupService.instance;
  PhotoBackupSettings? _settings;
  List<DeviceAlbum> _albums = const [];
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final settings = await _service.settings();
    if (!mounted) return;
    setState(() => _settings = settings);
    if (settings.enabled && _ownServer(settings)) await _loadAlbums(request: false);
  }

  bool _ownServer(PhotoBackupSettings settings) =>
      settings.serverName == null || settings.serverName == widget.serverName;

  Future<void> _loadAlbums({required bool request}) async {
    try {
      if (!await _service.library.permitted(request: request)) return;
      final albums = await _service.library.albums();
      if (mounted) setState(() => _albums = albums);
    } catch (_) {
      // The album choice is optional; "all photos" works without the list.
    }
  }

  Future<void> _apply(PhotoBackupSettings settings, {bool run = false}) async {
    final loc = photoLoc(context);
    setState(() => _saving = true);
    try {
      await _service.save(settings);
      if (!mounted) return;
      setState(() => _settings = settings);
      if (run) {
        await _loadAlbums(request: true);
        await _service.runNow(manual: true);
      }
    } catch (_) {
      if (mounted) showPhotoSnack(context, loc.photosActionFailed);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _freeUpSpace() async {
    final loc = photoLoc(context);
    final ({List<String> ids, int bytes}) freeable;
    try {
      freeable = await _service.freeable();
    } catch (_) {
      if (mounted) showPhotoSnack(context, loc.photosActionFailed);
      return;
    }
    if (!mounted) return;
    if (freeable.ids.isEmpty) {
      showPhotoSnack(context, loc.photosFreeUpSpaceNone);
      return;
    }
    final ok = await confirmPhotoAction(
      context,
      title: loc.photosFreeUpSpace,
      body: loc.photosFreeUpSpaceBody(freeable.ids.length, photoBytesLabel(freeable.bytes)),
      confirmLabel: loc.photosFreeUpSpaceConfirm,
      destructive: true,
    );
    if (!ok) return;
    try {
      final removed = await _service.freeUp(freeable.ids);
      if (mounted) showPhotoSnack(context, loc.photosFreeUpSpaceDone(removed));
    } catch (_) {
      if (mounted) showPhotoSnack(context, loc.photosActionFailed);
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = photoLoc(context);
    final settings = _settings;
    return Scaffold(
      appBar: AppBar(title: Text(loc.photosBackup)),
      body: settings == null
          ? const Center(child: CircularProgressIndicator())
          : !_ownServer(settings) && settings.enabled
              ? PhotoEmptyState(
                  icon: Icons.cloud_sync_outlined,
                  title: loc.photosBackupOtherServer(settings.serverName ?? ''),
                )
              : ListView(
                  children: [
                    SwitchListTile(
                      key: const ValueKey('photo-backup-enabled'),
                      title: Text(loc.photosBackupEnable),
                      subtitle: Text(loc.photosBackupEnableHint),
                      value: settings.enabled,
                      onChanged: _saving
                          ? null
                          : (value) => _apply(
                                settings.copyWith(enabled: value, serverName: widget.serverName),
                                run: value,
                              ),
                    ),
                    if (settings.enabled) ...[
                      ValueListenableBuilder<PhotoBackupStatus>(
                        valueListenable: _service.status,
                        builder: (context, status, _) => _statusTile(context, status),
                      ),
                      const Divider(),
                      SwitchListTile(
                        key: const ValueKey('photo-backup-wifi'),
                        title: Text(loc.photosBackupWifiOnly),
                        value: settings.wifiOnly,
                        onChanged: _saving ? null : (value) => _apply(settings.copyWith(wifiOnly: value)),
                      ),
                      SwitchListTile(
                        key: const ValueKey('photo-backup-charging'),
                        title: Text(loc.photosBackupCharging),
                        value: settings.chargingOnly,
                        onChanged: _saving ? null : (value) => _apply(settings.copyWith(chargingOnly: value)),
                      ),
                      if (!kIsWeb && Platform.isIOS)
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                          child: Text(loc.photosBackupIosNote,
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: Theme.of(context).colorScheme.onSurfaceVariant)),
                        ),
                      const Divider(),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                        child: Text(loc.photosBackupAlbums, style: Theme.of(context).textTheme.titleSmall),
                      ),
                      CheckboxListTile(
                        key: const ValueKey('photo-backup-all'),
                        title: Text(loc.photosBackupAllAlbums),
                        value: settings.albumIds.isEmpty,
                        onChanged: _saving ? null : (_) => _apply(settings.copyWith(albumIds: const [])),
                      ),
                      for (final album in _albums.where((a) => !a.isAll))
                        CheckboxListTile(
                          key: ValueKey('photo-backup-album-${album.id}'),
                          title: Text(album.name),
                          value: settings.albumIds.contains(album.id),
                          onChanged: _saving
                              ? null
                              : (checked) => _apply(settings.copyWith(albumIds: [
                                    ...settings.albumIds.where((id) => id != album.id),
                                    if (checked == true) album.id,
                                  ])),
                        ),
                      const Divider(),
                      ListTile(
                        key: const ValueKey('photo-free-up-space'),
                        leading: const Icon(Icons.cleaning_services_outlined),
                        title: Text(loc.photosFreeUpSpace),
                        onTap: _freeUpSpace,
                      ),
                    ],
                  ],
                ),
    );
  }

  Widget _statusTile(BuildContext context, PhotoBackupStatus status) {
    final loc = photoLoc(context);
    final (IconData icon, String title) = switch (status.phase) {
      PhotoBackupPhase.checking => (Icons.sync, loc.photosBackupChecking),
      PhotoBackupPhase.running => (Icons.cloud_upload_outlined, loc.photosBackupRunning(status.done, status.total)),
      PhotoBackupPhase.waitingForWifi => (Icons.wifi_off, loc.photosBackupWaitingWifi),
      PhotoBackupPhase.needsPermission => (Icons.lock_outline, loc.photosBackupPermission),
      PhotoBackupPhase.idle => status.lastRun == null
          ? (Icons.cloud_off_outlined, loc.photosBackupNever)
          : status.remaining > 0
              ? (Icons.cloud_queue, loc.photosBackupPending(status.remaining))
              : (Icons.cloud_done_outlined, loc.photosBackupUpToDate),
    };
    final lastRun = status.lastRun;
    final details = [
      if (lastRun != null && !status.busy)
        loc.photosBackupLastRun(
            DateFormat.yMMMd(Localizations.maybeLocaleOf(context)?.toLanguageTag()).add_Hm().format(lastRun)),
      if (status.lastFailed > 0 && !status.busy) loc.photosBackupErrors(status.lastFailed),
    ].join('\n');
    return Column(
      children: [
        ListTile(
          key: const ValueKey('photo-backup-status'),
          leading: Icon(icon),
          title: Text(title),
          subtitle: details.isEmpty ? null : Text(details),
          trailing: status.phase == PhotoBackupPhase.needsPermission
              ? TextButton(
                  onPressed: () async {
                    await _loadAlbums(request: true);
                    await _service.runNow(manual: true);
                  },
                  child: Text(loc.photosBackupGrant),
                )
              : status.busy
                  ? null
                  : TextButton(
                      key: const ValueKey('photo-backup-now'),
                      onPressed: () => _service.runNow(manual: true),
                      child: Text(loc.photosBackupNow),
                    ),
        ),
        if (status.phase == PhotoBackupPhase.running && status.total > 0)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: LinearProgressIndicator(value: status.done / status.total),
          ),
      ],
    );
  }
}
