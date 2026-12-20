// Surround sound for a receiver: mpv hands Dolby and DTS to the output as it
// is in the file instead of decoding it, so the receiver (or soundbar) does,
// with the Dolby Atmos and DTS:X those streams carry. Linux only, off by
// default, a setting of this device.
//
// The pure rules are at the top (they are what the unit tests cover); the
// controller below only applies them to mpv.
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:media_kit/media_kit.dart';
import 'package:player/utils/LoggerService.dart';
import 'package:player/utils/MpvAudioOutput.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'mpv_log_level_stub.dart'
    if (dart.library.io) 'mpv_log_level_io.dart';

/// Whether this build can pass sound through at all. Linux only: the sound
/// server (PipeWire/PulseAudio) is what knows which formats the receiver
/// takes, and the other platforms' libmpv builds are not verified to carry
/// FFmpeg's spdif muxer.
bool get audioPassthroughSupported =>
    !kIsWeb && defaultTargetPlatform == TargetPlatform.linux;

/// The formats mpv leaves for a receiver to decode (`audio-spdif`). Lossless
/// DTS goes whole (`dts-hd`); a receiver that only knows the core plays that
/// part of it.
const String passthroughFormats = 'ac3,eac3,dts-hd,truehd';

/// The output mpv may use while passing through. Only a sound server knows
/// what the receiver takes; ALSA, which mpv would try as well, plays the
/// undecoded sound on whatever it happens to open. And of the sound servers
/// only the PulseAudio protocol (PipeWire answers it too, and it is the one
/// socket the Flatpak has) refuses a format the output is not set up for:
/// mpv's own PipeWire output opens the stream anyway and then reloads it
/// forever ("no target node available") with the clock running free.
const String passthroughAudioOutput = 'pulse';

/// What mpv writes (at verbose level, prefix `cplayer`) when the output
/// refused the sound as it is. It says so nowhere else.
const String passthroughRefusedLogLine = 'Falling back to PCM output.';

/// Whether sound that is passed on would come out right: a receiver cannot
/// be muted from here (the player's mute is volume 0), nor play faster or
/// slower, which is how a listen-along follower stays in step.
bool mayPassThrough({
  required double volume,
  required double rate,
  required bool following,
}) =>
    volume > 0 && !following && rate == 1.0;

/// The formats still to pass on after the output refused the track with
/// [codec] (as mpv names it). Refused lossless DTS is tried once more as its
/// plain core (`dts`), which older receivers and optical outputs do take.
/// Empty when nothing changed: the refusal was about something else, and
/// trying the same formats again would only be refused again.
String passthroughWithoutRefused(String formats, String codec) {
  final left = formats.split(',').where((f) => f.isNotEmpty).toList();
  final lossless = left.indexOf('dts-hd');
  if (codec == 'dts' && lossless >= 0) {
    left[lossless] = 'dts';
  } else {
    left.remove(codec);
  }
  final result = left.join(',');
  return result == formats ? '' : result;
}

/// The setting, per device: it is about the receiver this computer is wired
/// to, not about the user. Cached in a notifier so playback never awaits
/// SharedPreferences.
class AudioPassthroughPreferences {
  static const _kEnabledKey = 'audio_passthrough_enabled';
  static final SharedPreferencesAsync _prefs = SharedPreferencesAsync();

  static final ValueNotifier<bool> enabled = ValueNotifier(false);

  static Future<void>? _loading;

  /// Loads the persisted value once; safe to call often.
  static Future<void> ensureLoaded() => _loading ??= _load();

  static Future<void> _load() async {
    try {
      enabled.value = await _prefs.getBool(_kEnabledKey) ?? false;
    } catch (_) {
      // No store (a test without one): the default stands.
    }
  }

  static Future<void> setEnabled(bool value) async {
    enabled.value = value;
    await _prefs.setBool(_kEnabledKey, value);
  }

  /// Whether streams are opened for passing through: the setting, where the
  /// platform can.
  static bool get active => audioPassthroughSupported && enabled.value;

  @visibleForTesting
  static void resetForTest() {
    _loading = null;
    enabled.value = false;
  }
}

/// What the controller needs of mpv; faked in the tests.
abstract class PassthroughMpv {
  Future<void> setProperty(String name, String value);

  /// The property as text, or null while mpv has none.
  Future<String?> getProperty(String name);

  /// Calls [listener] with every new value of [name]; mpv reports nothing
  /// while the property is unavailable.
  Future<void> observe(String name, void Function(String value) listener);

  /// The lowest level of mpv's log this client receives.
  void requestLogLevel(String level);

  double get volume;
  double get rate;
}

/// The handler's player as [PassthroughMpv].
class PlayerPassthroughMpv implements PassthroughMpv {
  PlayerPassthroughMpv(this.player);

  final Player player;

  // Dynamic dispatch, same reason as applyMpvNetworkOptions: the web stub
  // has none of these and a static call breaks dart2js even when unreachable.
  dynamic get _native => player.platform;

  @override
  Future<void> setProperty(String name, String value) async =>
      await _native.setProperty(name, value);

  @override
  Future<String?> getProperty(String name) async {
    try {
      return await _native.getProperty(name) as String?;
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> observe(
          String name, void Function(String value) listener) async =>
      await _native.observeProperty(name, (String value) async {
        listener(value);
      });

  @override
  void requestLogLevel(String level) =>
      requestMpvLogLevel(player.platform, level);

  @override
  double get volume => player.state.volume;

  @override
  double get rate => player.state.rate;
}

class AudioPassthroughController {
  AudioPassthroughController({
    required this.mpv,
    required this.following,
    this.normalLogLevel = 'warn',
    bool? ownsAudioOutput,
  }) : _ownsAudioOutput = ownsAudioOutput ?? mpvAudioOutput.isEmpty;

  final PassthroughMpv mpv;

  /// Whether this device plays along with another one right now.
  final bool Function() following;

  /// The log level the player runs at when nothing is passed through.
  final String normalLogLevel;

  // An `ao` pinned at build time (ISTER_MPV_AO, the headless runs) is not
  // ours to change.
  final bool _ownsAudioOutput;

  /// Whether the sound goes to the receiver as it is in the file right now.
  /// The volume is the receiver's then; the one here changes nothing.
  final ValueNotifier<bool> passedThrough = ValueNotifier(false);

  // The formats mpv was last told to pass on.
  String _applied = '';
  // What may still be passed on for the open item: everything, less what the
  // output refused since it was opened.
  String _candidates = passthroughFormats;
  bool _observing = false;
  bool _writing = false;
  // The formats the last handled refusal was about.
  String? _refused;
  Future<void> _queue = Future.value();

  /// A new item is about to be opened: it tries again what the output
  /// refused for the last one. Completes once mpv has the option, so the
  /// open that follows starts with it.
  Future<void> noteOpening() {
    _candidates = passthroughFormats;
    // The same formats as the last item started with may be refused again.
    _refused = null;
    passedThrough.value = false;
    return apply();
  }

  /// Brings mpv in line with the setting and with what is going on (volume,
  /// speed, playing along). Call on every change of those.
  Future<void> apply() => _queue = _queue.then((_) => _write()).catchError(
      (Object e) =>
          LoggerService().logger.w('audio passthrough: could not apply: $e'));

  /// A line of mpv's log; the refusal of the output is only told there.
  void onLog(String prefix, String text) {
    if (_applied.isEmpty) return;
    if (prefix != 'cplayer' || text.trim() != passthroughRefusedLogLine) return;
    // One refusal per set of formats: a line that was already on its way
    // while the answer to the previous one was being written is about the
    // formats of before, and would cost a format that was never tried.
    if (_writing || _refused == _applied) return;
    _refused = _applied;
    unawaited(_onRefused());
  }

  String get _wanted =>
      AudioPassthroughPreferences.active &&
              mayPassThrough(
                  volume: mpv.volume, rate: mpv.rate, following: following())
          ? _candidates
          : '';

  Future<void> _write() async {
    final formats = _wanted;
    // mpv starts the sound anew for this, which is heard: only on a change.
    if (formats == _applied) return;
    final wasOn = _applied.isNotEmpty;
    final on = formats.isNotEmpty;
    _writing = true;
    try {
      _applied = formats;
      await _set(formats, on: on, switched: on != wasOn);
    } finally {
      _writing = false;
    }
  }

  Future<void> _set(String formats,
      {required bool on, required bool switched}) async {
    if (on && !_observing) {
      _observing = true;
      await mpv.observe('audio-out-params/format',
          (format) => passedThrough.value = format.startsWith('spdif'));
    }
    // Only when passing through starts or ends: setting `ao` restarts the
    // sound by itself, with the formats of before.
    if (switched) {
      mpv.requestLogLevel(on ? 'v' : normalLogLevel);
      if (_ownsAudioOutput) {
        await mpv.setProperty('ao', on ? passthroughAudioOutput : '');
      }
    }
    await mpv.setProperty('audio-spdif', formats);
    if (!on) passedThrough.value = false;
  }

  // The output did not take the sound as it is. mpv goes on to decode it but
  // then waits for sound that does not come; setting the formats again gets
  // it going.
  Future<void> _onRefused() async {
    final codec = await mpv.getProperty('current-tracks/audio/codec') ?? '';
    _candidates = passthroughWithoutRefused(_candidates, codec);
    LoggerService().logger.i(
        'audio passthrough: the output does not take $codec as it is; '
        'passing on: "$_candidates"');
    await apply();
  }
}
