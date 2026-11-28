import 'package:material_ui/material_ui.dart';
import 'package:player/components/QueryErrorView.dart';
import 'package:player/graphql/fragmentPhoto.graphql.dart';
import 'package:player/utils/photos/PhotoService.dart';
import 'package:player/utils/photos/PhotoTimelineController.dart';

import 'PhotoTile.dart';
import 'PhotoUi.dart';
import 'PhotoViewerPage.dart';

/// The home page shelf of a photo library: the user's newest photos in a row.
class PhotoSlide extends StatefulWidget {
  const PhotoSlide({super.key, required this.serverName, this.service});

  final String serverName;
  final PhotoService? service;

  @override
  State<PhotoSlide> createState() => _PhotoSlideState();
}

class _PhotoSlideState extends State<PhotoSlide> {
  late final PhotoService _service = widget.service ?? PhotoService.instance;
  late Future<List<Fragment$fragmentPhoto>> _photos = _service.recent(widget.serverName, limit: 24);

  @override
  void initState() {
    super.initState();
    _service.revision.addListener(_reload);
  }

  @override
  void dispose() {
    _service.revision.removeListener(_reload);
    super.dispose();
  }

  void _reload() {
    if (mounted) setState(() => _photos = _service.recent(widget.serverName, limit: 24));
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Fragment$fragmentPhoto>>(
      future: _photos,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return QueryErrorView.compact(exception: snapshot.error, onRetry: _reload);
        }
        final photos = snapshot.data;
        if (photos == null) return const Center(child: CircularProgressIndicator());
        if (photos.isEmpty) {
          return Center(
            child: Text(photoLoc(context).photosEmptyTimeline,
                style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant)),
          );
        }
        return LayoutBuilder(
          builder: (context, constraints) {
            final extent = constraints.maxHeight;
            return ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              itemCount: photos.length,
              separatorBuilder: (_, _) => const SizedBox(width: 4),
              itemBuilder: (context, index) => ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: SizedBox.square(
                  dimension: extent,
                  child: PhotoTile(
                    photo: photos[index],
                    serverName: widget.serverName,
                    extent: extent,
                    onTap: () => pushPhotoPage(
                      context,
                      PhotoViewerPage(
                        serverName: widget.serverName,
                        sequence: StaticPhotoSequence(photos),
                        initialId: photos[index].id,
                        service: _service,
                      ),
                      fullscreen: true,
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
