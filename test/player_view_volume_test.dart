import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:player/components/PlayerView.dart';
import 'package:player/l10n/app_localizations.dart';

/// The volume row of the music player: shown only when the controller has a
/// volume to offer, it must fit in the same windows the bottom bar fits in,
/// and the slider and the speaker button drive the controller.
class _FakeController extends PlayerViewController {
  _FakeController({this.withVolume = true});

  final bool withVolume;
  final ValueNotifier<double> level = ValueNotifier(80);
  final ValueNotifier<bool> receiver = ValueNotifier(false);

  @override
  ValueListenable<bool>? get volumeSetByReceiver => receiver;

  @override
  ValueListenable<double>? get volume => withVolume ? level : null;
  @override
  void setVolume(double value) => level.value = value;
  @override
  bool get loading => false;
  @override
  String? get artUri => null;
  @override
  String? get artistLine => 'Olivia Rodrigo';
  @override
  String? get titleLine => 'honeybee';
  @override
  String? get albumLine => 'you seem pretty sad for a girl so in love';
  @override
  int get positionMs => 120000;
  @override
  int? get durationMs => 223000;
  @override
  bool get canSeek => true;
  @override
  bool get hasPrevious => true;
  @override
  bool get hasNext => true;
  @override
  List<PlayerQueueEntry> get previous => const [];
  @override
  List<PlayerQueueEntry> get upNext => const [];
  @override
  bool get supportsSleepTimer => true;
  @override
  bool get supportsRepeat => true;
  @override
  Widget? buildRating(BuildContext context, Color accent) => Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(
            5, (_) => const Icon(Icons.star_border, color: Colors.white)),
      );
  @override
  Widget buildPlayPauseButton(BuildContext context) =>
      const Icon(Icons.pause, size: 64);
  @override
  void skipToPrevious() {}
  @override
  void skipToNext() {}
  @override
  void seek(Duration position) {}
  @override
  void tapPrevious(int index) {}
  @override
  void tapUpNext(int index) {}
  @override
  Future<void> moveUpNext(int oldIndex, int newIndex) async {}
  @override
  Future<void> removeEntry(PlayerQueueEntry entry) async {}
}

Widget _app(PlayerViewController controller) => MaterialApp(
      localizationsDelegates: const [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: const [Locale('en')],
      home: PlayerView(controller: controller, onDismissed: () {}),
    );

void main() {
  Future<void> pump(WidgetTester tester, PlayerViewController controller,
      Size size) async {
    await tester.binding.setSurfaceSize(size);
    addTearDown(() => tester.binding.setSurfaceSize(null));
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(_app(controller));
    await tester.pumpAndSettle();
  }

  const slider = ValueKey('player-volume-slider');
  const mute = ValueKey('player-volume-mute');

  for (final size in const [
    Size(705, 750),
    Size(705, 620),
    Size(400, 700),
    Size(1100, 620),
    Size(800, 420),
  ]) {
    testWidgets('the volume row fits above the bottom bar at $size',
        (tester) async {
      await pump(tester, _FakeController(), size);

      expect(tester.takeException(), isNull);
      expect(find.byKey(slider), findsOneWidget);
      final queueButton = find.byIcon(Icons.queue_music);
      expect(tester.getBottomLeft(queueButton).dy,
          lessThanOrEqualTo(size.height));
      expect(tester.getBottomLeft(find.byKey(slider)).dy,
          lessThanOrEqualTo(tester.getTopLeft(queueButton).dy + 1));
    });
  }

  testWidgets('no volume row when the controller has no volume',
      (tester) async {
    await pump(tester, _FakeController(withVolume: false), const Size(705, 750));
    expect(find.byKey(slider), findsNothing);
    expect(find.byKey(mute), findsNothing);
  });

  testWidgets('dragging the slider sets the volume', (tester) async {
    final controller = _FakeController();
    await pump(tester, controller, const Size(705, 750));

    final rect = tester.getRect(find.byKey(slider));
    await tester.tapAt(Offset(rect.left + rect.width * 0.25, rect.center.dy));
    await tester.pump();

    expect(controller.level.value, closeTo(25, 6));
  });

  testWidgets('the slider is off while a receiver sets the volume',
      (tester) async {
    final controller = _FakeController();
    await pump(tester, controller, const Size(705, 750));

    controller.receiver.value = true;
    await tester.pump();
    expect(tester.widget<Slider>(find.byKey(slider)).onChanged, isNull);
    final rect = tester.getRect(find.byKey(slider));
    await tester.tapAt(Offset(rect.left + rect.width * 0.25, rect.center.dy));
    await tester.pump();
    expect(controller.level.value, 80);

    // Muting still works: it has the player decode the sound itself.
    await tester.tap(find.byKey(mute));
    await tester.pump();
    expect(controller.level.value, 0);

    controller.receiver.value = false;
    await tester.pump();
    expect(tester.widget<Slider>(find.byKey(slider)).onChanged, isNotNull);
  });

  testWidgets('the slider follows a volume set elsewhere', (tester) async {
    final controller = _FakeController();
    await pump(tester, controller, const Size(705, 750));

    controller.level.value = 30;
    await tester.pump();

    expect(tester.widget<Slider>(find.byKey(slider)).value, 30);
    expect(find.byIcon(Icons.volume_down), findsOneWidget);
  });

  testWidgets('the speaker button mutes and restores the last volume',
      (tester) async {
    final controller = _FakeController();
    await pump(tester, controller, const Size(705, 750));

    await tester.tap(find.byKey(mute));
    await tester.pump();
    expect(controller.level.value, 0);
    expect(find.byIcon(Icons.volume_off), findsOneWidget);

    await tester.tap(find.byKey(mute));
    await tester.pump();
    expect(controller.level.value, 80);
  });
}
