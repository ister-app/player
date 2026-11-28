import 'package:material_ui/material_ui.dart';
import 'package:player/utils/photos/PhotoGridLayout.dart';
import 'package:player/utils/photos/PhotoOfflineStore.dart';

import 'PhotoUi.dart';

/// The entry on the downloads page for photos kept offline. Renders nothing
/// while there are none.
class PhotoOfflineTile extends StatelessWidget {
  const PhotoOfflineTile({super.key, required this.serverName, required this.photos});

  final String serverName;
  final List<OfflinePhoto> photos;

  @override
  Widget build(BuildContext context) {
    if (photos.isEmpty) return const SizedBox.shrink();
    final loc = photoLoc(context);
    return Card(
      child: ListTile(
        key: const ValueKey('photo-offline-tile'),
        leading: const Icon(Icons.photo_library_outlined),
        title: Text(loc.photosOfflineTitle),
        subtitle: Text(loc.photosPhotoCount(photos.length)),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(
            builder: (_) => PhotoOfflinePage(serverName: serverName))),
      ),
    );
  }
}

/// The photos kept on this device, viewable without the server: a grid, and a
/// full-screen pager with zoom. Nothing here touches the network.
class PhotoOfflinePage extends StatefulWidget {
  const PhotoOfflinePage({super.key, required this.serverName, this.store});

  final String serverName;
  final PhotoOfflineStore? store;

  @override
  State<PhotoOfflinePage> createState() => _PhotoOfflinePageState();
}

class _PhotoOfflinePageState extends State<PhotoOfflinePage> {
  late final PhotoOfflineStore _store = widget.store ?? PhotoOfflineStore.instance;
  late Future<List<OfflinePhoto>> _photos = _store.list(widget.serverName);
  final Set<String> _selected = {};

  void _reload() => setState(() {
        _selected.clear();
        _photos = _store.list(widget.serverName);
      });

  Future<void> _remove() async {
    await _store.remove(widget.serverName, _selected.toList());
    if (mounted) _reload();
  }

  @override
  Widget build(BuildContext context) {
    final loc = photoLoc(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(_selected.isEmpty ? loc.photosOfflineTitle : loc.photosSelectedCount(_selected.length)),
        actions: [
          if (_selected.isNotEmpty)
            IconButton(
              key: const ValueKey('photo-offline-remove'),
              icon: const Icon(Icons.delete_outline),
              tooltip: MaterialLocalizations.of(context).deleteButtonTooltip,
              onPressed: _remove,
            ),
        ],
      ),
      body: FutureBuilder<List<OfflinePhoto>>(
        future: _photos,
        builder: (context, snapshot) {
          final photos = snapshot.data;
          if (photos == null) return const Center(child: CircularProgressIndicator());
          if (photos.isEmpty) {
            return PhotoEmptyState(icon: Icons.photo_library_outlined, title: loc.photosEmptyList);
          }
          return LayoutBuilder(
            builder: (context, constraints) {
              final layout = PhotoGridLayout.forWidth(constraints.maxWidth);
              return GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: layout.columns,
                  mainAxisSpacing: layout.spacing,
                  crossAxisSpacing: layout.spacing,
                ),
                itemCount: photos.length,
                itemBuilder: (context, index) {
                  final item = photos[index];
                  final selected = _selected.contains(item.photo.id);
                  void toggle() => setState(() {
                        if (!_selected.remove(item.photo.id)) _selected.add(item.photo.id);
                      });
                  return GestureDetector(
                    key: ValueKey('photo-offline-${item.photo.id}'),
                    onTap: _selected.isNotEmpty
                        ? toggle
                        : () => Navigator.of(context, rootNavigator: true).push(MaterialPageRoute<void>(
                            builder: (_) => _OfflineViewer(photos: photos, initialIndex: index))),
                    onLongPress: toggle,
                    onSecondaryTap: toggle,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.file(
                          item.file,
                          fit: BoxFit.cover,
                          // Decode at tile size: these are 2048 px previews.
                          cacheWidth: (layout.tileExtent * MediaQuery.devicePixelRatioOf(context)).ceil(),
                          errorBuilder: (_, _, _) => const Icon(Icons.broken_image_outlined),
                        ),
                        if (selected)
                          const Positioned(
                            left: 4,
                            top: 4,
                            child: Icon(Icons.check_circle, color: Colors.white, shadows: [Shadow(blurRadius: 4)]),
                          ),
                      ],
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}

class _OfflineViewer extends StatelessWidget {
  const _OfflineViewer({required this.photos, required this.initialIndex});

  final List<OfflinePhoto> photos;
  final int initialIndex;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      appBar: AppBar(backgroundColor: Colors.black45, foregroundColor: Colors.white, elevation: 0),
      body: PageView.builder(
        controller: PageController(initialPage: initialIndex),
        itemCount: photos.length,
        itemBuilder: (context, index) => InteractiveViewer(
          maxScale: 6,
          child: Center(
            child: Image.file(
              photos[index].file,
              fit: BoxFit.contain,
              errorBuilder: (_, _, _) => const Icon(Icons.broken_image_outlined, color: Colors.white54),
            ),
          ),
        ),
      ),
    );
  }
}
