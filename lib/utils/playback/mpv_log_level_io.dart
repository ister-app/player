import 'dart:ffi';

import 'package:ffi/ffi.dart';
import 'package:media_kit/media_kit.dart';

/// Changes the lowest level of mpv's log that [platformPlayer] receives.
/// media_kit only sets it once, when the player is created
/// (`PlayerConfiguration.logLevel`); this is the same libmpv call on the same
/// client handle. Only imported through the conditional import in
/// AudioPassthrough.dart — `dart:ffi` does not compile for the web.
void requestMpvLogLevel(Object? platformPlayer, String level) {
  if (platformPlayer is! NativePlayer) return;
  final ctx = platformPlayer.ctx;
  if (ctx == nullptr) return;
  final min = level.toNativeUtf8();
  try {
    platformPlayer.mpv.mpv_request_log_messages(ctx, min.cast());
  } finally {
    calloc.free(min);
  }
}
