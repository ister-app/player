import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:player/utils/LoginManager.dart';
import 'package:player/utils/photos/PhotoService.dart';
import 'package:player/utils/photos/PhotoUploadApi.dart';

import 'PhotoUi.dart';

/// What a batch of uploads came to.
@immutable
class PhotoUploadSummary {
  const PhotoUploadSummary({this.added = 0, this.duplicates = 0, this.failed = 0});

  final int added;
  final int duplicates;
  final int failed;
}

/// Uploads [sources] one after the other, reporting how many are done.
/// Pure of UI so it can be tested against a fake server.
Future<PhotoUploadSummary> uploadPhotoSources(
  PhotoUploadApi api,
  List<PhotoUploadSource> sources, {
  String? albumId,
  void Function(int done, int total)? onProgress,
}) async {
  var added = 0, duplicates = 0, failed = 0;
  for (var i = 0; i < sources.length; i++) {
    onProgress?.call(i, sources.length);
    try {
      final state = await api.upload(sources[i], albumId: albumId);
      if (state.duplicate) {
        duplicates++;
      } else {
        added++;
      }
    } on PhotoUploadException {
      failed++;
    }
  }
  onProgress?.call(sources.length, sources.length);
  return PhotoUploadSummary(added: added, duplicates: duplicates, failed: failed);
}

/// Lets the user pick photos and videos on this device and uploads them to
/// their own photos, or into [albumId]. Works on every platform the file
/// picker does, so contributing to a shared album does not need a phone.
Future<void> pickAndUploadPhotos(BuildContext context, {required String serverName, String? albumId}) async {
  final loc = photoLoc(context);
  final service = PhotoService.instance;
  final String? nodeUrl;
  try {
    nodeUrl = (await service.config(serverName)).uploadNodeUrl;
  } catch (_) {
    if (context.mounted) showPhotoSnack(context, loc.photosActionFailed);
    return;
  }
  if (nodeUrl == null) {
    if (context.mounted) showPhotoSnack(context, loc.photosUploadUnavailable);
    return;
  }
  final picked = await FilePicker.pickFiles(type: FileType.media, dialogTitle: loc.photosAddPhotos);
  if (picked.isEmpty || !context.mounted) return;

  final sources = <PhotoUploadSource>[];
  for (final file in picked) {
    final xFile = file.xFile;
    DateTime? modified;
    try {
      modified = await xFile.lastModified();
    } catch (_) {
      // Not every platform knows; the server then files it under today.
    }
    sources.add(PhotoUploadSource(
      name: file.name,
      size: await xFile.length(),
      openRead: xFile.openRead,
      takenAt: modified,
    ));
  }
  if (!context.mounted) return;

  final progress = ValueNotifier<(int, int)>((0, sources.length));
  final api = PhotoUploadApi(
    nodeUrl: nodeUrl,
    auth: PhotoUploadAuth.bearer(() => LoginManager.getToken(serverName)),
  );
  showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (_) => PopScope(
      canPop: false,
      child: AlertDialog(
        content: ValueListenableBuilder<(int, int)>(
          valueListenable: progress,
          builder: (dialogContext, value, _) => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              LinearProgressIndicator(value: value.$2 == 0 ? null : value.$1 / value.$2),
              const SizedBox(height: 16),
              Text(loc.photosUploadProgress(value.$1, value.$2)),
            ],
          ),
        ),
      ),
    ),
  );
  final PhotoUploadSummary summary;
  try {
    summary = await uploadPhotoSources(api, sources,
        albumId: albumId, onProgress: (done, total) => progress.value = (done, total));
  } finally {
    api.close();
    if (context.mounted) Navigator.of(context, rootNavigator: true).pop();
    progress.dispose();
  }
  service.notifyChanged();
  if (!context.mounted) return;
  showPhotoSnack(context, [
    if (summary.added > 0) loc.photosUploadDone(summary.added),
    if (summary.duplicates > 0) loc.photosUploadDuplicates(summary.duplicates),
    if (summary.failed > 0) loc.photosUploadFailed(summary.failed),
  ].join(' · '));
}
