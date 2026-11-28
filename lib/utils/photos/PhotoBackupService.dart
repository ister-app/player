import 'dart:async';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:workmanager/workmanager.dart';

import '../DevicePreferences.dart';
import '../LoggerService.dart';
import '../LoginManager.dart';
import 'PhotoService.dart';
import 'PhotoUploadApi.dart';
import 'backup/DevicePhotoLibrary.dart';
import 'backup/PhotoBackupEngine.dart';
import 'backup/PhotoBackupIndex.dart';

/// What the user chose for the backup of this device.
@immutable
class PhotoBackupSettings {
  const PhotoBackupSettings({
    this.enabled = false,
    this.serverName,
    this.wifiOnly = true,
    this.chargingOnly = false,
    this.albumIds = const [],
  });

  final bool enabled;

  /// The one server this device backs up to.
  final String? serverName;
  final bool wifiOnly;

  /// Applies to background runs, where the OS can hold the work until the
  /// phone is on the charger. The app itself cannot ask for the battery state.
  final bool chargingOnly;

  /// Device albums to back up; empty = everything.
  final List<String> albumIds;

  PhotoBackupSettings copyWith({
    bool? enabled,
    String? serverName,
    bool? wifiOnly,
    bool? chargingOnly,
    List<String>? albumIds,
  }) =>
      PhotoBackupSettings(
        enabled: enabled ?? this.enabled,
        serverName: serverName ?? this.serverName,
        wifiOnly: wifiOnly ?? this.wifiOnly,
        chargingOnly: chargingOnly ?? this.chargingOnly,
        albumIds: albumIds ?? this.albumIds,
      );
}

enum PhotoBackupPhase { idle, checking, running, waitingForWifi, needsPermission }

@immutable
class PhotoBackupStatus {
  const PhotoBackupStatus({
    this.phase = PhotoBackupPhase.idle,
    this.done = 0,
    this.total = 0,
    this.lastRun,
    this.lastFailed = 0,
    this.remaining = 0,
  });

  final PhotoBackupPhase phase;
  final int done;
  final int total;
  final DateTime? lastRun;
  final int lastFailed;

  /// Items the last run did not get to.
  final int remaining;

  bool get busy => phase == PhotoBackupPhase.checking || phase == PhotoBackupPhase.running;
}

/// The backup of this device's camera roll to one Ister server.
///
/// Two ways in, one engine ([PhotoBackupEngine]):
///
/// * **While the app is open** a run starts at launch and whenever the user
///   asks, authenticated with the login like any other request.
/// * **In the background** the OS starts [photoBackupDispatcher] in an isolate
///   of its own — Android through WorkManager (periodic, held until the
///   network and charging conditions are met), iOS through a BGProcessingTask,
///   which runs when iOS sees fit. There is no login there; the run uses the
///   device's *backup token*, fetched once when the backup is switched on.
///
/// Only Android and iOS have a camera roll to back up ([supported]).
class PhotoBackupService {
  PhotoBackupService._();

  static final PhotoBackupService instance = PhotoBackupService._();

  static bool get supported => !kIsWeb && (Platform.isAndroid || Platform.isIOS);

  /// Also the BGTaskScheduler identifier in `Info.plist` and `AppDelegate`.
  static const taskName = 'app.ister.player.photoBackup';

  static const _kEnabled = 'photo_backup_enabled';
  static const _kServer = 'photo_backup_server';
  static const _kWifiOnly = 'photo_backup_wifi_only';
  static const _kCharging = 'photo_backup_charging_only';
  static const _kAlbums = 'photo_backup_albums';
  static const _kToken = 'photo_backup_token';
  static const _kNodeUrl = 'photo_backup_node_url';
  static const _kLastRun = 'photo_backup_last_run';
  static const _kLastFailed = 'photo_backup_last_failed';
  static const _kRemaining = 'photo_backup_remaining';
  static const _kHeartbeat = 'photo_backup_heartbeat';

  static final SharedPreferencesAsync _prefs = SharedPreferencesAsync();

  final ValueNotifier<PhotoBackupStatus> status = ValueNotifier(const PhotoBackupStatus());

  /// The device's photo library. The settings page reads the album list from
  /// it; tests replace it with a fake.
  DevicePhotoLibrary library = PhotoManagerLibrary();

  /// Test seam for the connectivity check.
  @visibleForTesting
  Future<bool> Function()? wifiProbe;

  bool _running = false;
  bool _stop = false;
  bool _workmanagerReady = false;

  // ---- settings ------------------------------------------------------------------

  Future<PhotoBackupSettings> settings() async => PhotoBackupSettings(
        enabled: await _prefs.getBool(_kEnabled) ?? false,
        serverName: await _prefs.getString(_kServer),
        wifiOnly: await _prefs.getBool(_kWifiOnly) ?? true,
        chargingOnly: await _prefs.getBool(_kCharging) ?? false,
        albumIds: await _prefs.getStringList(_kAlbums) ?? const [],
      );

  /// Stores the settings and brings the background schedule in line. Switching
  /// the backup on fetches this device's backup token, which needs the server
  /// to be reachable right now; a failure leaves the backup off and rethrows.
  Future<void> save(PhotoBackupSettings settings) async {
    if (settings.enabled && settings.serverName != null) {
      await _ensureToken(settings.serverName!);
    }
    await _prefs.setBool(_kEnabled, settings.enabled);
    if (settings.serverName != null) await _prefs.setString(_kServer, settings.serverName!);
    await _prefs.setBool(_kWifiOnly, settings.wifiOnly);
    await _prefs.setBool(_kCharging, settings.chargingOnly);
    await _prefs.setStringList(_kAlbums, settings.albumIds);
    if (!settings.enabled) {
      _stop = true;
      await _prefs.remove(_kToken);
    }
    await _schedule(settings);
  }

  /// Fetches (or re-fetches) the device's backup token and remembers it with
  /// the node the uploads go to, for the runs that happen without a login.
  Future<void> _ensureToken(String serverName) async {
    final nodeUrl = (await PhotoService.instance.config(serverName)).uploadNodeUrl;
    if (nodeUrl == null) {
      throw PhotoUploadException(404, 'This server takes no photo uploads');
    }
    final api = PhotoUploadApi(
      nodeUrl: nodeUrl,
      auth: PhotoUploadAuth.bearer(() => LoginManager.getToken(serverName)),
    );
    try {
      final token = await api.backupToken(await DevicePreferences.getDeviceId());
      await _prefs.setString(_kToken, token);
      await _prefs.setString(_kNodeUrl, nodeUrl);
    } finally {
      api.close();
    }
  }

  // ---- lifecycle -----------------------------------------------------------------

  /// Called once from `main`: re-arms the background schedule (an OS update or
  /// a reinstall may have dropped it) and starts a run when the backup is on.
  Future<void> ensureStarted() async {
    if (!supported) return;
    try {
      final current = await settings();
      await _loadStoredStatus();
      if (!current.enabled) return;
      await _schedule(current);
      // A beat after launch: the first frames and the login come first.
      unawaited(Future<void>.delayed(const Duration(seconds: 8), () => runNow()));
    } catch (e) {
      LoggerService().logger.w('Photo backup did not start: $e');
    }
  }

  Future<void> _loadStoredStatus() async {
    final lastRun = await _prefs.getString(_kLastRun);
    status.value = PhotoBackupStatus(
      lastRun: lastRun == null ? null : DateTime.tryParse(lastRun),
      lastFailed: await _prefs.getInt(_kLastFailed) ?? 0,
      remaining: await _prefs.getInt(_kRemaining) ?? 0,
    );
  }

  Future<void> _schedule(PhotoBackupSettings settings) async {
    if (!supported) return;
    try {
      if (!_workmanagerReady) {
        await Workmanager().initialize(photoBackupDispatcher);
        _workmanagerReady = true;
      }
      if (!settings.enabled) {
        await Workmanager().cancelByUniqueName(taskName);
        return;
      }
      final constraints = Constraints(
        networkType: settings.wifiOnly ? NetworkType.unmetered : NetworkType.connected,
        requiresCharging: settings.chargingOnly,
        requiresBatteryNotLow: true,
      );
      if (Platform.isIOS) {
        // A processing task is one-shot: it is registered again after every
        // run (and here at every launch), and iOS picks the moment.
        await Workmanager().registerProcessingTask(taskName, taskName,
            initialDelay: const Duration(minutes: 15), constraints: constraints);
      } else {
        await Workmanager().registerPeriodicTask(taskName, taskName,
            frequency: const Duration(hours: 2),
            constraints: constraints,
            existingWorkPolicy: ExistingPeriodicWorkPolicy.update);
      }
    } catch (e) {
      // The foreground backup still works; say so in the log rather than fail the save.
      LoggerService().logger.w('Could not schedule the background photo backup: $e');
    }
  }

  // ---- running -------------------------------------------------------------------

  Future<bool> _onWifi() async {
    final probe = wifiProbe;
    if (probe != null) return probe();
    try {
      final results = await Connectivity().checkConnectivity().timeout(const Duration(seconds: 3));
      return results.contains(ConnectivityResult.wifi) || results.contains(ConnectivityResult.ethernet);
    } catch (_) {
      return false;
    }
  }

  /// Another run (this isolate or the background one) reported in recently.
  Future<bool> _busyElsewhere() async {
    final beat = await _prefs.getInt(_kHeartbeat) ?? 0;
    return DateTime.now().millisecondsSinceEpoch - beat < 90 * 1000;
  }

  Future<File> _indexFile() async =>
      File('${(await getApplicationSupportDirectory()).path}/photo_backup_index.json');

  /// Runs the backup now, in this isolate. [manual] is the user tapping
  /// "back up now": it asks for the photo permission when needed, where an
  /// automatic run just reports that it is missing.
  Future<void> runNow({bool manual = false}) async {
    if (!supported || _running) return;
    final current = await settings();
    final serverName = current.serverName;
    if (!current.enabled || serverName == null) return;
    if (!manual && await _busyElsewhere()) return;
    _running = true;
    _stop = false;
    final before = status.value;
    try {
      if (!await library.permitted(request: manual)) {
        status.value = PhotoBackupStatus(
            phase: PhotoBackupPhase.needsPermission, lastRun: before.lastRun, remaining: before.remaining);
        return;
      }
      if (current.wifiOnly && !await _onWifi()) {
        status.value = PhotoBackupStatus(
            phase: PhotoBackupPhase.waitingForWifi, lastRun: before.lastRun, remaining: before.remaining);
        return;
      }
      status.value = PhotoBackupStatus(phase: PhotoBackupPhase.checking, lastRun: before.lastRun);
      final nodeUrl = (await PhotoService.instance.config(serverName)).uploadNodeUrl;
      if (nodeUrl == null) return;
      final api = PhotoUploadApi(
        nodeUrl: nodeUrl,
        auth: PhotoUploadAuth.bearer(() => LoginManager.getToken(serverName)),
      );
      try {
        final result = await _run(api, current, onProgress: (done, total) {
          status.value = PhotoBackupStatus(
              phase: PhotoBackupPhase.running, done: done, total: total, lastRun: before.lastRun);
        });
        if (result.uploaded > 0) PhotoService.instance.notifyChanged();
      } finally {
        api.close();
      }
    } catch (e) {
      LoggerService().logger.w('Photo backup failed: $e');
    } finally {
      _running = false;
      if (status.value.busy) await _loadStoredStatus();
    }
  }

  Future<PhotoBackupResult> _run(
    PhotoUploadApi api,
    PhotoBackupSettings settings, {
    Duration? budget,
    void Function(int done, int total)? onProgress,
  }) async {
    final index = PhotoBackupIndex(await _indexFile());
    await index.load();
    var lastBeat = 0;
    Future<void> beat() async {
      final now = DateTime.now().millisecondsSinceEpoch;
      if (now - lastBeat < 20 * 1000) return;
      lastBeat = now;
      await _prefs.setInt(_kHeartbeat, now);
    }

    await beat();
    final engine = PhotoBackupEngine(
      api: api,
      library: library,
      index: index,
      deviceId: await DevicePreferences.getDeviceId(),
    );
    try {
      final result = await engine.run(
        albumIds: settings.albumIds,
        budget: budget,
        shouldStop: () => _stop,
        onProgress: (done, total) {
          unawaited(beat());
          onProgress?.call(done, total);
        },
      );
      await _prefs.setString(_kLastRun, DateTime.now().toIso8601String());
      await _prefs.setInt(_kLastFailed, result.failed);
      await _prefs.setInt(_kRemaining, result.remaining);
      status.value = PhotoBackupStatus(
          lastRun: DateTime.now(), lastFailed: result.failed, remaining: result.remaining);
      return result;
    } finally {
      await _prefs.remove(_kHeartbeat);
    }
  }

  /// The body of a background run: no widgets, no login, a time budget.
  Future<void> runInBackground() async {
    if (!supported) return;
    final current = await settings();
    final token = await _prefs.getString(_kToken);
    final nodeUrl = await _prefs.getString(_kNodeUrl);
    if (!current.enabled || token == null || nodeUrl == null) return;
    try {
      if (await _busyElsewhere()) return;
      if (!await library.permitted(request: false)) return;
      if (current.wifiOnly && !await _onWifi()) return;
      final api = PhotoUploadApi(nodeUrl: nodeUrl, auth: PhotoUploadAuth.backupToken(token));
      try {
        // Android grants a worker ten minutes; iOS decides per run and gives
        // no warning that is worth planning around, so stay well inside both.
        await _run(api, current, budget: Duration(minutes: Platform.isIOS ? 4 : 8));
      } finally {
        api.close();
      }
    } finally {
      if (Platform.isIOS) await _schedule(current);
    }
  }

  // ---- free up space ---------------------------------------------------------------

  /// What may be removed from this device right now; see
  /// [PhotoBackupEngine.freeable]. Needs the server: nothing is offered on
  /// the strength of the local index alone.
  Future<({List<String> ids, int bytes})> freeable() async {
    final current = await settings();
    final serverName = current.serverName;
    if (!supported || serverName == null) return (ids: const <String>[], bytes: 0);
    final nodeUrl = (await PhotoService.instance.config(serverName)).uploadNodeUrl;
    if (nodeUrl == null) return (ids: const <String>[], bytes: 0);
    final api = PhotoUploadApi(
      nodeUrl: nodeUrl,
      auth: PhotoUploadAuth.bearer(() => LoginManager.getToken(serverName)),
    );
    try {
      final index = PhotoBackupIndex(await _indexFile());
      await index.load();
      final engine = PhotoBackupEngine(
        api: api,
        library: library,
        index: index,
        deviceId: await DevicePreferences.getDeviceId(),
      );
      return await engine.freeable(albumIds: current.albumIds);
    } finally {
      api.close();
    }
  }

  /// Deletes [ids] from the device (the OS asks the user once more) and
  /// forgets them in the index. Returns how many are really gone.
  Future<int> freeUp(List<String> ids) async {
    if (ids.isEmpty) return 0;
    final deleted = await library.delete(ids);
    final index = PhotoBackupIndex(await _indexFile());
    await index.load();
    index.forget(deleted);
    await index.save();
    return deleted.length;
  }
}

/// The entry point WorkManager / BGTaskScheduler start in a fresh isolate.
/// It must be a top-level function and survive tree shaking.
@pragma('vm:entry-point')
void photoBackupDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    try {
      await PhotoBackupService.instance.runInBackground();
    } catch (_) {
      // A failed run is not worth a retry storm: the next scheduled one tries again.
    }
    return true;
  });
}
