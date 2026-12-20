import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:player/l10n/app_localizations.dart';
import 'package:player/pages/ServerSettingsPlaybackPage.dart';
import 'package:player/utils/playback/AudioPassthrough.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

/// The surround pass-through switch on the playback settings page: a setting
/// of this computer, offered on Linux only.
void main() {
  const section = ValueKey('playback-section-sound');
  const toggle = ValueKey('playback-audio-passthrough');

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    AudioPassthroughPreferences.resetForTest();
  });

  tearDown(AudioPassthroughPreferences.resetForTest);

  Future<void> pump(WidgetTester tester) async {
    // Tall enough for the lazy list to build its last section.
    await tester.binding.setSurfaceSize(const Size(800, 1600));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(const MaterialApp(
      localizationsDelegates: [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: [Locale('en')],
      home: ServerSettingsPlaybackPage(serverName: 'test.example'),
    ));
    await tester.pumpAndSettle();
  }

  testWidgets('Linux offers the switch, off by default, and it sticks',
      (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.linux;
    await pump(tester);

    expect(find.byKey(section), findsOneWidget);
    expect(tester.widget<SwitchListTile>(find.byKey(toggle)).value, isFalse);

    await tester.ensureVisible(find.byKey(toggle));
    await tester.tap(find.byKey(toggle));
    await tester.pumpAndSettle();

    expect(AudioPassthroughPreferences.enabled.value, isTrue);
    expect(tester.widget<SwitchListTile>(find.byKey(toggle)).value, isTrue);
    expect(await SharedPreferencesAsync().getBool('audio_passthrough_enabled'),
        isTrue);
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('no other platform shows it', (tester) async {
    for (final platform in TargetPlatform.values) {
      if (platform == TargetPlatform.linux) continue;
      debugDefaultTargetPlatformOverride = platform;
      await pump(tester);
      expect(find.byKey(const ValueKey('playback-section-during')),
          findsOneWidget, reason: '$platform');
      expect(find.byKey(section), findsNothing, reason: '$platform');
      await tester.pumpWidget(const SizedBox());
    }
    debugDefaultTargetPlatformOverride = null;
  });
}
