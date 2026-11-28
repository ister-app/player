import 'package:flutter/foundation.dart';
import 'package:player/graphql/fragmentPhoto.graphql.dart';
import 'package:player/graphql/schema.graphql.dart';

import '../ImageUtil.dart';
import '../StreamTokenService.dart';

/// The URLs of a photo's bytes. They live on the node that serves the photo's
/// directory ([Fragment$fragmentPhoto.nodeUrl]), not necessarily on the server
/// the app talks GraphQL to, and carry the stream token like artwork does.
class PhotoUrls {
  PhotoUrls._();

  /// The picture to show in a grid or as the first paint of the viewer. Goes
  /// through `ArtworkImage`, which appends the `width` bucket. Null while the
  /// server has no preview (still reading the file, or it cannot be decoded).
  static String? thumb(Fragment$fragmentPhoto photo, String serverName) =>
      photo.hasPreview ? _url(photo, 'thumb', serverName) : null;

  /// Full resolution in a format every platform decodes: the file itself for
  /// JPEG/PNG/WebP, a server-rendered JPEG for HEIC and RAW.
  static String full(Fragment$fragmentPhoto photo, String serverName) =>
      _url(photo, 'full', serverName);

  /// The untouched file, served as a download.
  static String original(Fragment$fragmentPhoto photo, String serverName) =>
      _url(photo, 'original', serverName);

  /// The clip of a live photo.
  static String motion(Fragment$fragmentPhoto photo, String serverName) =>
      _url(photo, 'motion', serverName);

  /// The HLS master of a video, or null for a still. Native plays the file as
  /// it is (phones record what mpv decodes); a browser cannot, so web asks for
  /// the transcode, as the main player does.
  static String? video(Fragment$fragmentPhoto photo, String serverName) {
    final mediaFileId = photo.mediaFileId;
    if (photo.kind != Enum$PhotoKind.VIDEO || mediaFileId == null) return null;
    return ImageUtil.buildMasterUrl(photo.nodeUrl, mediaFileId,
        token: StreamTokenService.getToken(serverName),
        direct: !kIsWeb,
        transcode: kIsWeb);
  }

  static String _url(Fragment$fragmentPhoto photo, String what, String serverName) {
    final base = '${photo.nodeUrl}/photo/${photo.id}/$what';
    final token = StreamTokenService.getToken(serverName);
    return token != null ? '$base?token=$token' : base;
  }
}
