import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:player/utils/DeviceCommandService.dart';
import 'package:player/utils/DeviceService.dart';
import 'package:player/utils/LoggerService.dart';
import 'package:player/utils/LoginManager.dart';
import 'package:player/utils/ServerStore.dart';

/// Registers this device with every configured server and opens its command
/// channels without a page having to be built.
///
/// `ServerHomePage` does the same for the server on screen, which is enough
/// for an app somebody is looking at. An app started hidden at login builds
/// no shell, and a computer that should be a "play on" target has to be one
/// for all its servers — so background mode starts presence from `main`.
/// Both services are idempotent; the page's own calls simply find it done.
class HeadlessPresence {
  HeadlessPresence({
    Future<List<String>> Function()? servers,
    Future<String?> Function(String server)? waitForToken,
    Future<bool> Function(String server)? connect,
    this.retryDelays = const [
      Duration(seconds: 10),
      Duration(seconds: 30),
      Duration(minutes: 1),
      Duration(minutes: 5),
    ],
  })  : _servers = servers ?? ServerStore.list,
        _waitForToken = waitForToken ?? LoginManager.waitForToken,
        _connect = connect ?? _registerAndListen;

  static final HeadlessPresence instance = HeadlessPresence();

  final Future<List<String>> Function() _servers;
  final Future<String?> Function(String server) _waitForToken;
  final Future<bool> Function(String server) _connect;

  /// Waits between attempts; the last one repeats. A login right after boot
  /// often beats the network, and a server can be down for an evening.
  final List<Duration> retryDelays;

  final Set<String> _running = {};
  bool _stopped = false;

  /// Starts (idempotently) one retry loop per configured server.
  Future<void> start() async {
    _stopped = false;
    for (final server in await _servers()) {
      if (_running.add(server)) unawaited(_run(server));
    }
  }

  /// Ends the retry loops. What is already connected stays connected.
  void stop() => _stopped = true;

  @visibleForTesting
  bool isRunning(String server) => _running.contains(server);

  Future<void> _run(String server) async {
    try {
      for (var attempt = 0; !_stopped; attempt++) {
        try {
          // A server the user removed meanwhile is nobody's business.
          if (!(await _servers()).contains(server)) return;
          // Null without a stored login: nothing to announce, but the user
          // may sign in later through the UI, which registers by itself.
          final token = await _waitForToken(server);
          if (token != null && await _connect(server)) return;
        } catch (e) {
          LoggerService().logger.w('background presence for $server: $e');
        }
        final delay = retryDelays[attempt.clamp(0, retryDelays.length - 1)];
        await Future<void>.delayed(delay);
      }
    } finally {
      _running.remove(server);
    }
  }

  static Future<bool> _registerAndListen(String server) async {
    await DeviceService.instance.ensureRegistered(server);
    if (!DeviceService.instance.isRegistered(server)) return false;
    await DeviceCommandService.instance.ensureStarted(server);
    return true;
  }
}
