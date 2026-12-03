import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:player/routes/AppRouter.gr.dart';
import 'package:player/utils/MediaPlayerHandler.dart';

import 'support/harness.dart';

/// Playing from somewhere other than the beginning: a far forward seek, a
/// stream opened mid-file (what resuming does) and a seek back to before that
/// open position. The server starts its transcode at the segment that is asked
/// for, so each of these must play within a bound that does not depend on how
/// much of the file lies before it.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  // Generous for a starved CI node, but far below the minutes a transcode
  // that has to catch up from the beginning is given elsewhere in this suite.
  const landWithin = Duration(seconds: 45);

  testWidgets('far seek, mid-file open and a seek back all start playing',
      (tester) async {
    await bootApp(tester);
    await enterServerShell(tester);

    // The last movie: movie_playback_test warms the first one's cache, and
    // this test is about segments nobody asked for yet.
    final movies =
        await gqlRaw('{ movies(size: 50) { content { id name } } }');
    final movie = (movies['movies']['content'] as List).last;
    final movieId = movie['id'] as String;

    await pushRoute(tester, MovieRoute(movieId: movieId));
    await tapVideoPlay(tester);

    final handler = MediaPlayerHandler.instance;
    final player = handler.player;
    await pumpUntil(
      tester,
      () => player.state.playing && player.state.duration > Duration.zero,
      timeout: const Duration(minutes: 3),
      description: 'playback to start',
    );

    Future<void> expectPlayingFrom(Duration target, String what) async {
      await pumpUntil(
        tester,
        () =>
            player.state.position >= target + const Duration(seconds: 2) &&
            player.state.position < target + const Duration(seconds: 40),
        timeout: landWithin,
        description: '$what to play on from $target '
            '(position ${player.state.position}, '
            'buffering ${player.state.buffering})',
      );
    }

    // The fixtures are three minutes; all targets sit on different segments.
    // 1. Far ahead, right after the start: nothing there has been produced.
    const far = Duration(seconds: 150);
    await handler.seek(far);
    await expectPlayingFrom(far, 'the far forward seek');

    // 2. What resuming does: the stream opened at a position mid-file.
    const resume = Duration(seconds: 100);
    await handler.reopenStreamAt(resume.inMilliseconds);
    await expectPlayingFrom(resume, 'the stream opened mid-file');
    expect(handler.streamOpenPositionMs, resume.inMilliseconds);

    // 3. Back to before the open position: a re-open at the new position,
    //    onto segments between the ones the steps above produced.
    const back = Duration(seconds: 40);
    await handler.seek(back);
    await expectPlayingFrom(back, 'the seek to before the open position');
    expect(handler.streamOpenPositionMs, back.inMilliseconds,
        reason: 'a seek to before the open position re-opens the stream there');

    await handler.stop();
  });
}
