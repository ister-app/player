import 'package:flutter_test/flutter_test.dart';
import 'package:media_kit/media_kit.dart';
import 'package:player/utils/playback/PlaybackCore.dart';
import 'package:player/utils/playback/StallWatchdog.dart';

class _FakePlayer implements Player {
  PlayerState current = const PlayerState();

  @override
  PlayerState get state => current;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeCore implements PlaybackCore {
  final _FakePlayer fakePlayer = _FakePlayer();
  final List<int> reopenedAt = [];
  int reopenedAtOpenPosition = 0;

  @override
  Player get player => fakePlayer;
  @override
  bool intendsToPlay = true;
  @override
  String? currentMediaUrl = 'https://server/hls/1/master.m3u8';
  @override
  String? serverName = 'server';
  @override
  int streamOpenPositionMs = 0;
  @override
  bool get followMode => false;

  @override
  Future<void> reopenStreamAt(int positionMs) async =>
      reopenedAt.add(positionMs);
  @override
  Future<void> reopenCurrentStream() async => reopenedAtOpenPosition++;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  late _FakeCore core;
  late DateTime now;
  late StallWatchdog watchdog;

  const target = Duration(minutes: 60);

  void advance(Duration by) => now = now.add(by);

  void playerIs({
    required bool playing,
    required bool buffering,
    required Duration position,
  }) {
    core.fakePlayer.current = PlayerState(
      playing: playing,
      buffering: buffering,
      position: position,
      duration: const Duration(hours: 2),
    );
  }

  setUp(() {
    core = _FakeCore();
    now = DateTime(2026, 1, 1, 12);
    watchdog = StallWatchdog(core, now: () => now);
    // A stream that has been playing from the start for a while.
    watchdog.noteOpened(0);
    advance(const Duration(minutes: 5));
    watchdog.notePosition(const Duration(minutes: 5));
  });

  test('a seek that keeps buffering is re-opened at its target', () {
    watchdog.noteSeek(target);
    playerIs(playing: true, buffering: true, position: target);

    advance(const Duration(seconds: 10));
    watchdog.tick();
    expect(core.reopenedAt, isEmpty, reason: 'a far seek gets time to start');

    advance(const Duration(seconds: 11));
    watchdog.tick();
    expect(core.reopenedAt, [target.inMilliseconds]);
    expect(core.reopenedAtOpenPosition, 0,
        reason: 'not at the position the stream was opened at');
  });

  test('it re-opens once: after that the load watchdog owns the stream', () {
    watchdog.noteSeek(target);
    playerIs(playing: true, buffering: true, position: target);
    advance(const Duration(seconds: 21));
    watchdog.tick();
    advance(const Duration(seconds: 21));
    watchdog.tick();

    expect(core.reopenedAt, hasLength(1));
  });

  test('a seek that starts playing is left alone', () {
    watchdog.noteSeek(target);
    advance(const Duration(seconds: 3));
    watchdog.notePosition(target + const Duration(seconds: 2));
    expect(watchdog.pendingSeek, isNull);

    playerIs(
        playing: true,
        buffering: true, // a later hiccup is not this seek's business
        position: target + const Duration(seconds: 2));
    advance(const Duration(seconds: 30));
    watchdog.tick();

    expect(core.reopenedAt, isEmpty);
  });

  test('a late position event of before a backward seek does not settle it',
      () {
    const back = Duration(minutes: 4, seconds: 58);
    watchdog.noteSeek(back);
    // The position stream still delivers where playback was before the seek.
    advance(const Duration(milliseconds: 50));
    watchdog.notePosition(const Duration(minutes: 5));

    expect(watchdog.pendingSeek, back);
  });

  test('playing without buffering is not a stall, whatever the position', () {
    watchdog.noteSeek(target);
    playerIs(playing: true, buffering: false, position: target);
    advance(const Duration(seconds: 30));
    watchdog.tick();

    expect(core.reopenedAt, isEmpty);
  });

  test('time spent paused does not count', () {
    watchdog.noteSeek(target);
    playerIs(playing: false, buffering: false, position: target);
    core.intendsToPlay = false;
    advance(const Duration(minutes: 2));
    watchdog.tick();

    core.intendsToPlay = true;
    playerIs(playing: true, buffering: true, position: target);
    advance(const Duration(seconds: 5));
    watchdog.tick();
    expect(core.reopenedAt, isEmpty);

    advance(const Duration(seconds: 16));
    watchdog.tick();
    expect(core.reopenedAt, [target.inMilliseconds]);
  });

  test('a new seek restarts the wait, and only the last target counts', () {
    watchdog.noteSeek(target);
    playerIs(playing: true, buffering: true, position: target);
    advance(const Duration(seconds: 15));
    const second = Duration(minutes: 90);
    watchdog.noteSeek(second);
    playerIs(playing: true, buffering: true, position: second);
    advance(const Duration(seconds: 15));
    watchdog.tick();
    expect(core.reopenedAt, isEmpty);

    advance(const Duration(seconds: 6));
    watchdog.tick();
    expect(core.reopenedAt, [second.inMilliseconds]);
  });

  test('opening a stream forgets a pending seek', () {
    watchdog.noteSeek(target);
    watchdog.noteOpened(target.inMilliseconds);

    expect(watchdog.pendingSeek, isNull);
  });
}
