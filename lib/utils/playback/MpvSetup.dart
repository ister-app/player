// mpv process-level setup for the app's single media_kit Player: the demuxer
// cache budget per device class and the ffmpeg/mpv network options that keep
// backgrounded HLS playback from hanging. Pure functions of the platform —
// nothing here reads playback state — so they live outside MediaPlayerHandler.
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:media_kit/media_kit.dart';
import 'package:player/utils/LoggerService.dart';
import 'package:player/utils/MpvAudioOutput.dart';

/// Make HLS playback more resilient in the background. Android throttles the
/// network when the app is backgrounded, which can stall mpv's segment
/// fetches indefinitely. These ffmpeg/mpv options make the underlying HTTP
/// connections time out and auto-reconnect instead of hanging forever.
Future<void> applyMpvNetworkOptions(Player player) async {
  if (kIsWeb) return;
  final platform = player.platform;
  if (platform is! NativePlayer) return;
  const reconnect =
      'reconnect=1,reconnect_streamed=1,reconnect_on_network_error=1,reconnect_delay_max=30';
  // Setting demuxer-lavf-o here REPLACES the options media_kit configured at
  // player init (seg_max_retry, allowed_extensions) — merge them back in.
  // extension_picky=1 must be EXPLICIT even though it is ffmpeg's default:
  // mpv ≥ 0.40 force-sets extension_picky=0 whenever the user leaves it out
  // of demuxer-lavf-o (demux_lavf.c, "known FFmpeg bugs"), and with picky
  // off ffmpeg stops dropping the in-manifest `.srt` subtitle renditions.
  // Those tracks then win the language preference over the side-loaded
  // external SRTs (_loadExternalSubtitleTracks) and re-deliver segment cues
  // on every seek/refetch, which libass stacks as doubled subtitle lines.
  // http_persistent=0 belongs with it: ffmpeg 8.x only rejects the `.srt`
  // rendition mid-parse of its sub playlist, leaving the shared keep-alive
  // playlist connection desynced — the *video* playlist then reads garbage
  // ("parse_playlist error", "Empty segment") and playback is a black
  // screen with a growing live-style duration. A fresh connection per
  // playlist makes the rejection harmless. ffmpeg 9 drops unsupported
  // renditions before parsing ("Can't support the subtitle") and never
  // hits this.
  const demuxerExtras =
      'seg_max_retry=5,strict=experimental,allowed_extensions=ALL,'
      'extension_picky=1,http_persistent=0';
  try {
    // Dynamic dispatch: on web media_kit substitutes a stub NativePlayer
    // without setProperty, so a static call breaks dart2js/dart2wasm even
    // though this code is unreachable there.
    final dynamic native = platform;
    await applyMpvAudioOutput(player);
    final framedrop = mpvFramedrop(defaultTargetPlatform);
    if (framedrop != null) await native.setProperty('framedrop', framedrop);
    // One by one: a libmpv that does not know a filter name must not take
    // the rest of the setup down with it.
    for (final option in mpvVideoQualityOptions(defaultTargetPlatform).entries) {
      try {
        await native.setProperty(option.key, option.value);
      } catch (e) {
        LoggerService().logger.w('mpv refused ${option.key}: $e');
      }
    }
    // media_kit turns on cache-on-disk but sets no demuxer-cache-dir, and
    // libmpv runs with config=no, under which mpv resolves no user cache
    // dir on any platform (path.c hands out NULL for everything but an
    // explicit config dir). So every demuxer open (one per HLS
    // sub-playlist) logs "Failed to create file cache" and buffers in RAM
    // anyway. Say so explicitly.
    await native.setProperty('cache-on-disk', 'no');
    await native.setProperty('network-timeout', '30');
    await native.setProperty('stream-lavf-o', reconnect);
    await native.setProperty('demuxer-lavf-o', '$reconnect,$demuxerExtras');
    LoggerService().logger.d('Applied mpv network reconnect options');
  } catch (e) {
    LoggerService().logger.w('Failed to set mpv network options: $e');
  }
}

/// mpv's `--framedrop`, or null to leave mpv's own default (`vo`) alone.
///
/// When video falls behind the audio clock (e.g. right after unpausing on a
/// low-end TV), `vo` only drops frames *after* they were decoded, copied and
/// uploaded — on Android's mediacodec-copy path that keeps the pipeline
/// saturated for seconds (a visible slideshow until it catches up). Dropping
/// at the decoder as well skips the expensive part and recovers within a few
/// frames. A desktop has the headroom to simply show the late frame: there
/// the decoder drop only turns a hiccup nobody would have seen into a
/// visible skip.
String? mpvFramedrop(TargetPlatform platform) =>
    platform == TargetPlatform.android ? 'decoder+vo' : null;

/// Scaling and dithering for the platforms with a GPU to spare.
///
/// media_kit configures every player for the weakest device it runs on:
/// bilinear scaling, no dithering, none of the corrections. That is right
/// for a phone or a TV box and a visible loss on a desktop, where the same
/// mpv on its own defaults looks sharper and calmer — these *are* those
/// defaults, spelled out because media_kit overrode them. They only do
/// something where mpv itself scales, i.e. where the output is sized to the
/// widget ([fitVideoOutputToWidget]) instead of to the video.
Map<String, String> mpvVideoQualityOptions(TargetPlatform platform) {
  const desktop = {
    TargetPlatform.linux,
    TargetPlatform.windows,
    TargetPlatform.macOS,
  };
  if (!desktop.contains(platform)) return const {};
  return const {
    'scale': 'lanczos',
    'dscale': 'hermite',
    'dither': 'fruit',
    'correct-downscaling': 'yes',
    'linear-downscaling': 'yes',
    'sigmoid-upscaling': 'yes',
    'hdr-compute-peak': 'auto',
  };
}

/// Whether the video output is rendered at the size of the widget showing
/// it (`VideoControllerConfiguration.fitOutputToWidget`) rather than at the
/// video's own size.
///
/// That is what puts [mpvVideoQualityOptions] to work: at the video's own
/// size mpv never scales, and Flutter stretches or shrinks the texture with
/// a bilinear tap — soft when a 720p file fills a large screen, shimmering
/// when a 4K one sits in a small window. Linux only for now: the Windows and
/// macOS outputs take the same size message but have not been tried with
/// sizes that change while a video plays.
bool get fitVideoOutputToWidget =>
    !kIsWeb && defaultTargetPlatform == TargetPlatform.linux;

/// mpv demuxer cache budget. media_kit applies this value to *both*
/// demuxer-max-bytes and demuxer-max-back-bytes, so the real ceiling is
/// twice what is returned here. On low-RAM devices (2GB Android TV boxes)
/// the 320MB desktop default lets the process grow past 800MB RSS and the
/// lowmemorykiller SIGKILLs the app mid-playback — scale down there.
int demuxerBufferSize() {
  const desktop = 320 * 1024 * 1024;
  const mobile = 64 * 1024 * 1024;
  const lowRam = 32 * 1024 * 1024;
  // iOS has no readable total-memory figure (see totalPhysicalMemory), and
  // its per-app jetsam limit is a fraction of installed RAM regardless — a
  // 640MB demuxer budget gets the process killed without a log line or a
  // crash report, the same way the lowmemorykiller does on 2GB Android TV
  // boxes. Pick the mobile tier unconditionally rather than measure.
  if (!kIsWeb && Platform.isIOS) return mobile;
  final totalRam = totalPhysicalMemory();
  if (totalRam != null && totalRam < 3 * 1024 * 1024 * 1024) return lowRam;
  return desktop;
}

/// Total physical memory in bytes, or null when it cannot be determined.
///
/// Only Android and Linux expose procfs. On iOS and macOS there is no
/// synchronous equivalent — `ProcessInfo` in dart:io reports this process's
/// RSS, not the machine's RAM, and `IosDeviceInfo` carries no memory figure
/// (and is async besides) — so callers handle null themselves.
int? totalPhysicalMemory() {
  if (kIsWeb || !(Platform.isAndroid || Platform.isLinux)) return null;
  try {
    final memInfo = File('/proc/meminfo').readAsStringSync();
    final match = RegExp(r'MemTotal:\s+(\d+) kB').firstMatch(memInfo);
    if (match == null) return null;
    return int.parse(match.group(1)!) * 1024;
  } catch (_) {
    return null;
  }
}
