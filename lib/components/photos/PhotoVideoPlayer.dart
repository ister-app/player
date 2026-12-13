import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:player/utils/MediaPlayerHandler.dart';
import 'package:player/utils/playback/MpvSetup.dart';

import 'PhotoUi.dart';

/// Plays one video of a photo library (or the clip of a live photo) in place.
///
/// It has a player of its own instead of going through `MediaPlayerHandler`:
/// such a clip is not a queue item, has no watch progress to sync and should
/// neither show in the mini player nor take over the OS media controls. What
/// the app was playing is paused when this starts.
class PhotoVideoPlayer extends StatefulWidget {
  const PhotoVideoPlayer({
    super.key,
    required this.url,
    this.loop = false,
    this.showControls = true,
    this.onEnded,
  });

  final String url;
  final bool loop;

  /// Off for a live photo's clip, which just plays over the still.
  final bool showControls;
  final VoidCallback? onEnded;

  @override
  State<PhotoVideoPlayer> createState() => _PhotoVideoPlayerState();
}

class _PhotoVideoPlayerState extends State<PhotoVideoPlayer> {
  late final Player _player = Player();
  late final VideoController _controller = VideoController(
    _player,
    configuration: VideoControllerConfiguration(
      fitOutputToWidget: fitVideoOutputToWidget,
    ),
  );
  StreamSubscription<bool>? _completed;

  @override
  void initState() {
    super.initState();
    unawaited(MediaPlayerHandler.instance.pause());
    _completed = _player.stream.completed.listen((done) {
      if (done) widget.onEnded?.call();
    });
    unawaited(_start());
  }

  Future<void> _start() async {
    await applyMpvNetworkOptions(_player);
    await _player.setPlaylistMode(widget.loop ? PlaylistMode.single : PlaylistMode.none);
    await _player.open(Media(widget.url));
  }

  @override
  void dispose() {
    _completed?.cancel();
    unawaited(_player.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Video(
      controller: _controller,
      fit: BoxFit.contain,
      fill: Colors.black,
      controls: widget.showControls ? (state) => _Controls(player: _player) : NoVideoControls,
    );
  }
}

/// Play/pause on tap and a seek bar: all a holiday clip needs.
class _Controls extends StatelessWidget {
  const _Controls({required this.player});

  final Player player;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: player.playOrPause,
        ),
        Center(
          child: StreamBuilder<bool>(
            stream: player.stream.playing,
            initialData: player.state.playing,
            builder: (context, playing) => AnimatedOpacity(
              opacity: playing.data == true ? 0 : 1,
              duration: const Duration(milliseconds: 150),
              child: const IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(color: Colors.black45, shape: BoxShape.circle),
                  child: Padding(
                    padding: EdgeInsets.all(12),
                    child: Icon(Icons.play_arrow, color: Colors.white, size: 48),
                  ),
                ),
              ),
            ),
          ),
        ),
        Positioned(
          left: 8,
          right: 8,
          bottom: 8,
          child: SafeArea(
            top: false,
            child: StreamBuilder<Duration>(
              stream: player.stream.position,
              initialData: player.state.position,
              builder: (context, position) {
                final total = player.state.duration;
                final at = position.data ?? Duration.zero;
                final max = total.inMilliseconds <= 0 ? 1.0 : total.inMilliseconds.toDouble();
                return Row(
                  children: [
                    Text(photoDurationLabel(at.inMilliseconds),
                        style: const TextStyle(color: Colors.white, fontSize: 12)),
                    Expanded(
                      child: Slider(
                        value: at.inMilliseconds.toDouble().clamp(0.0, max),
                        max: max,
                        onChanged: (value) => player.seek(Duration(milliseconds: value.round())),
                      ),
                    ),
                    Text(photoDurationLabel(total.inMilliseconds),
                        style: const TextStyle(color: Colors.white, fontSize: 12)),
                  ],
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
