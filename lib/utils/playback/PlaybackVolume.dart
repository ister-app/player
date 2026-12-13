import 'package:media_kit/media_kit.dart';
import 'package:player/utils/SystemLevels.dart';

/// The output volume as a remote control sees and sets it, 0-100.
///
/// On a phone or TV that is the device's media volume — the one the hardware
/// keys and the fullscreen swipe gesture move, and the only one that makes a
/// silent device audible. Elsewhere it is the player's own volume, the one the
/// volume slider in the video controls moves.
class PlaybackVolume {
  static Future<int?> read(Player player) async {
    final levels = SystemLevels.instance;
    try {
      final value = levels.isSupported
          ? await levels.getVolume() * 100
          : player.state.volume;
      return value.round().clamp(0, 100);
    } catch (_) {
      // A missing platform implementation must not cost the heartbeat.
      return null;
    }
  }

  static Future<void> apply(Player player, int volume) async {
    final target = volume.clamp(0, 100);
    final levels = SystemLevels.instance;
    if (levels.isSupported) {
      await levels.setVolume(target / 100);
    } else {
      await player.setVolume(target.toDouble());
    }
  }
}
