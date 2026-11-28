import 'package:material_ui/material_ui.dart';
import 'package:player/graphql/fragmentPhoto.graphql.dart';
import 'package:player/graphql/fragmentPhotoDetail.graphql.dart';
import 'package:player/utils/photos/PhotoService.dart';

import 'PhotoUi.dart';

/// Everything known about one photo: when and where it was taken, with what,
/// the file behind it and the albums it is in.
Future<void> showPhotoInfoSheet(
  BuildContext context, {
  required String serverName,
  required Fragment$fragmentPhoto photo,
  PhotoService? service,
}) {
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (_) => _PhotoInfoSheet(
      serverName: serverName,
      photo: photo,
      service: service ?? PhotoService.instance,
    ),
  );
}

class _PhotoInfoSheet extends StatefulWidget {
  const _PhotoInfoSheet({required this.serverName, required this.photo, required this.service});

  final String serverName;
  final Fragment$fragmentPhoto photo;
  final PhotoService service;

  @override
  State<_PhotoInfoSheet> createState() => _PhotoInfoSheetState();
}

class _PhotoInfoSheetState extends State<_PhotoInfoSheet> {
  late final Future<Fragment$fragmentPhotoDetail?> _detail =
      widget.service.detail(widget.serverName, widget.photo.id);

  @override
  Widget build(BuildContext context) {
    final loc = photoLoc(context);
    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.75),
        child: FutureBuilder<Fragment$fragmentPhotoDetail?>(
          future: _detail,
          builder: (context, snapshot) {
            final detail = snapshot.data;
            return ListView(
              shrinkWrap: true,
              padding: const EdgeInsets.only(bottom: 16),
              children: [
                _row(Icons.calendar_today_outlined, loc.photosDetailTaken,
                    photoDateLabel(context, widget.photo.takenAt)),
                if (snapshot.connectionState != ConnectionState.done)
                  const Padding(
                    padding: EdgeInsets.all(24),
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (detail == null)
                  ListTile(leading: const Icon(Icons.error_outline), title: Text(loc.photosActionFailed))
                else
                  ..._details(context, detail),
              ],
            );
          },
        ),
      ),
    );
  }

  List<Widget> _details(BuildContext context, Fragment$fragmentPhotoDetail detail) {
    final loc = photoLoc(context);
    final size = [
      if (detail.width != null && detail.height != null) '${detail.width} × ${detail.height}',
      photoBytesLabel(detail.sizeBytes),
    ].join(' · ');
    final camera = [detail.make, detail.model].whereType<String>().join(' ');
    final exposure = [
      if (detail.focalLength != null) '${_trim(detail.focalLength!)} mm',
      if (detail.fNumber != null) 'ƒ/${_trim(detail.fNumber!)}',
      if (detail.exposureTime != null) '${detail.exposureTime} s',
      if (detail.iso != null) 'ISO ${detail.iso}',
    ].join(' · ');
    final place = detail.place;
    final placeLine = place == null
        ? null
        : [place.name, place.state, place.country].whereType<String>().toSet().join(', ');
    final coordinates = detail.latitude == null || detail.longitude == null
        ? null
        : '${detail.latitude!.toStringAsFixed(5)}, ${detail.longitude!.toStringAsFixed(5)}';
    return [
      _row(Icons.insert_drive_file_outlined, loc.photosDetailFile, detail.fileName, size),
      if (camera.isNotEmpty || exposure.isNotEmpty)
        _row(Icons.photo_camera_outlined, loc.photosDetailCamera,
            camera.isEmpty ? exposure : camera,
            camera.isEmpty ? detail.lens : [detail.lens, exposure].whereType<String>().where((s) => s.isNotEmpty).join('\n')),
      if (placeLine != null || coordinates != null)
        _row(Icons.place_outlined, loc.photosDetailPlace, placeLine ?? coordinates!,
            placeLine == null ? null : coordinates),
      if (detail.folder.isNotEmpty) _row(Icons.folder_outlined, loc.photosDetailFolder, detail.folder),
      if (detail.albums.isNotEmpty)
        _row(Icons.photo_album_outlined, loc.photosDetailAlbums, detail.albums.map((a) => a.name).join(', ')),
      if (detail.uploadedBy?.name != null)
        _row(Icons.cloud_upload_outlined, loc.photosDetailUploadedBy, detail.uploadedBy!.name!),
    ];
  }

  static String _trim(double value) =>
      value == value.roundToDouble() ? value.round().toString() : value.toStringAsFixed(1);

  Widget _row(IconData icon, String label, String value, [String? extra]) {
    return ListTile(
      leading: Icon(icon),
      title: Text(value),
      subtitle: Text(extra == null || extra.isEmpty ? label : '$extra\n$label'),
      isThreeLine: extra != null && extra.contains('\n'),
      dense: true,
    );
  }
}
