import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:player/utils/ImageUtil.dart';
import 'package:player/utils/playback/AudioPassthrough.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

class _FakeMpv implements PassthroughMpv {
  final List<String> writes = [];
  final List<String> logLevels = [];
  final Map<String, void Function(String)> observers = {};
  String? codec;

  @override
  double volume = 100;
  @override
  double rate = 1.0;

  @override
  Future<void> setProperty(String name, String value) async =>
      writes.add('$name=$value');

  @override
  Future<String?> getProperty(String name) async =>
      name == 'current-tracks/audio/codec' ? codec : null;

  @override
  Future<void> observe(String name, void Function(String value) listener) async =>
      observers[name] = listener;

  @override
  void requestLogLevel(String level) => logLevels.add(level);
}

void main() {
  group('mayPassThrough', () {
    test('only at full speed, audible and not playing along', () {
      expect(mayPassThrough(volume: 100, rate: 1.0, following: false), isTrue);
      expect(mayPassThrough(volume: 1, rate: 1.0, following: false), isTrue);
      // The player's mute is volume 0, and a receiver cannot be muted from here.
      expect(mayPassThrough(volume: 0, rate: 1.0, following: false), isFalse);
      expect(mayPassThrough(volume: 100, rate: 1.02, following: false), isFalse);
      expect(mayPassThrough(volume: 100, rate: 1.0, following: true), isFalse);
    });
  });

  group('passthroughWithoutRefused', () {
    test('refused lossless DTS is tried once more as its core', () {
      expect(passthroughWithoutRefused(passthroughFormats, 'dts'),
          'ac3,eac3,dts,truehd');
    });

    test('refused plain DTS is dropped', () {
      expect(passthroughWithoutRefused('ac3,eac3,dts,truehd', 'dts'),
          'ac3,eac3,truehd');
    });

    test('a refused codec is dropped, the others stay', () {
      expect(passthroughWithoutRefused(passthroughFormats, 'eac3'),
          'ac3,dts-hd,truehd');
      expect(passthroughWithoutRefused('truehd', 'truehd'), '');
    });

    test('a refusal that is about nothing in the list ends passing through',
        () {
      expect(passthroughWithoutRefused(passthroughFormats, 'aac'), '');
      expect(passthroughWithoutRefused(passthroughFormats, ''), '');
    });
  });

  group('master url', () {
    test('asks for the audio of the file only when told to', () {
      final plain = ImageUtil.buildMasterUrl('https://n', '7',
          token: 't', direct: false, transcode: true);
      expect(plain, isNot(contains('copyAudio')));

      final kept = ImageUtil.buildMasterUrl('https://n', '7',
          token: 't', direct: false, transcode: true, copyAudio: true);
      expect(kept, contains('&copyAudio=true'));
      expect(kept, endsWith('&token=t'));
    });
  });

  group('AudioPassthroughController', () {
    late _FakeMpv mpv;
    late bool following;
    late AudioPassthroughController controller;

    setUp(() async {
      SharedPreferencesAsyncPlatform.instance =
          InMemorySharedPreferencesAsync.empty();
      AudioPassthroughPreferences.resetForTest();
      debugDefaultTargetPlatformOverride = TargetPlatform.linux;
      mpv = _FakeMpv();
      following = false;
      controller = AudioPassthroughController(
          mpv: mpv, following: () => following, ownsAudioOutput: true);
    });

    tearDown(() {
      debugDefaultTargetPlatformOverride = null;
      AudioPassthroughPreferences.resetForTest();
    });

    test('leaves mpv alone while the setting is off', () async {
      await controller.noteOpening();
      await controller.apply();
      expect(mpv.writes, isEmpty);
      expect(mpv.logLevels, isEmpty);
      expect(mpv.observers, isEmpty);
    });

    test('never passes through on another platform', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      await AudioPassthroughPreferences.setEnabled(true);
      await controller.noteOpening();
      expect(mpv.writes, isEmpty);
    });

    test('hands the formats to a sound server, and only writes on a change',
        () async {
      await AudioPassthroughPreferences.setEnabled(true);
      await controller.noteOpening();
      expect(mpv.writes, ['ao=pulse', 'audio-spdif=$passthroughFormats']);
      expect(mpv.logLevels, ['v']);

      // mpv restarts the sound on every write: a repeat must not reach it.
      await controller.apply();
      await controller.noteOpening();
      expect(mpv.writes, hasLength(2));
    });

    test('leaves a pinned ao alone', () async {
      controller = AudioPassthroughController(
          mpv: mpv, following: () => false, ownsAudioOutput: false);
      await AudioPassthroughPreferences.setEnabled(true);
      await controller.noteOpening();
      expect(mpv.writes, ['audio-spdif=$passthroughFormats']);
    });

    test('decodes while muted, off speed or playing along, and comes back',
        () async {
      await AudioPassthroughPreferences.setEnabled(true);
      await controller.noteOpening();

      for (final change in <(void Function(), void Function())>[
        (() => mpv.volume = 0, () => mpv.volume = 60),
        (() => mpv.rate = 0.98, () => mpv.rate = 1.0),
        (() => following = true, () => following = false),
      ]) {
        mpv.writes.clear();
        mpv.logLevels.clear();
        change.$1();
        await controller.apply();
        expect(mpv.writes, ['ao=', 'audio-spdif=']);
        expect(mpv.logLevels, ['warn']);

        mpv.writes.clear();
        change.$2();
        await controller.apply();
        expect(mpv.writes,
            ['ao=pulse', 'audio-spdif=$passthroughFormats']);
      }
    });

    test('reports whether the output really takes the sound as it is',
        () async {
      await AudioPassthroughPreferences.setEnabled(true);
      await controller.noteOpening();
      final report = mpv.observers['audio-out-params/format']!;

      report('spdif-eac3');
      expect(controller.passedThrough.value, isTrue);
      report('floatp');
      expect(controller.passedThrough.value, isFalse);

      // Switching it off does not wait for mpv to say so; a new item starts
      // out as not passed through either.
      report('spdif-ac3');
      await AudioPassthroughPreferences.setEnabled(false);
      await controller.apply();
      expect(controller.passedThrough.value, isFalse);
    });

    test('a refusal sets the formats again without the refused one', () async {
      await AudioPassthroughPreferences.setEnabled(true);
      await controller.noteOpening();
      mpv.writes.clear();

      // Two lines about the same formats are one refusal: the second was
      // already on its way, and must not cost a format that was never tried.
      mpv.codec = 'dts';
      controller.onLog('cplayer', 'Falling back to PCM output.\n');
      controller.onLog('cplayer', 'Falling back to PCM output.\n');
      await pumpEventQueue();
      // Only the formats are set again: setting `ao` as well would restart
      // the sound once more with the old ones.
      expect(mpv.writes, ['audio-spdif=ac3,eac3,dts,truehd']);

      // Refused as plain DTS too: decoded from here on, the rest stays.
      controller.onLog('cplayer', 'Falling back to PCM output.');
      await pumpEventQueue();
      expect(mpv.writes.last, 'audio-spdif=ac3,eac3,truehd');

      // The next item tries everything again.
      await controller.noteOpening();
      expect(mpv.writes.last, 'audio-spdif=$passthroughFormats');
    });

    test('other log lines, and a refusal while off, change nothing', () async {
      controller.onLog('cplayer', 'Falling back to PCM output.');
      await AudioPassthroughPreferences.setEnabled(true);
      await controller.noteOpening();
      mpv.writes.clear();
      controller.onLog('ao', 'Falling back to PCM output.');
      controller.onLog('cplayer', 'AO: [pipewire] 48000Hz 5.1 6ch spdif-ac3');
      await pumpEventQueue();
      expect(mpv.writes, isEmpty);
    });
  });
}
