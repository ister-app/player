import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:player/utils/playback/MpvSetup.dart';

void main() {
  group('mpvFramedrop', () {
    test('drops at the decoder on Android only', () {
      expect(mpvFramedrop(TargetPlatform.android), 'decoder+vo');
    });

    test('leaves mpv\'s default alone everywhere else', () {
      for (final platform in TargetPlatform.values) {
        if (platform == TargetPlatform.android) continue;
        expect(mpvFramedrop(platform), isNull, reason: '$platform');
      }
    });
  });

  group('mpvVideoQualityOptions', () {
    test('restores mpv\'s scalers and dithering on the desktops', () {
      for (final platform in const [
        TargetPlatform.linux,
        TargetPlatform.windows,
        TargetPlatform.macOS,
      ]) {
        final options = mpvVideoQualityOptions(platform);
        expect(options['scale'], 'lanczos', reason: '$platform');
        expect(options['dscale'], 'hermite', reason: '$platform');
        expect(options['dither'], 'fruit', reason: '$platform');
        expect(options['correct-downscaling'], 'yes', reason: '$platform');
      }
    });

    test('keeps media_kit\'s cheap settings on phones and TV boxes', () {
      for (final platform in const [
        TargetPlatform.android,
        TargetPlatform.iOS,
        TargetPlatform.fuchsia,
      ]) {
        expect(mpvVideoQualityOptions(platform), isEmpty, reason: '$platform');
      }
    });
  });

  group('fitVideoOutputToWidget', () {
    tearDown(() => debugDefaultTargetPlatformOverride = null);

    test('is on for Linux', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.linux;
      expect(fitVideoOutputToWidget, isTrue);
    });

    test('is off where the output has not been tried with it', () {
      for (final platform in const [
        TargetPlatform.android,
        TargetPlatform.iOS,
        TargetPlatform.macOS,
        TargetPlatform.windows,
      ]) {
        debugDefaultTargetPlatformOverride = platform;
        expect(fitVideoOutputToWidget, isFalse, reason: '$platform');
      }
    });
  });
}
