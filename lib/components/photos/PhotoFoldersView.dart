import 'package:material_ui/material_ui.dart';
import 'package:player/components/ArtworkImage.dart';
import 'package:player/components/QueryErrorView.dart';
import 'package:player/components/TvFocusable.dart';
import 'package:player/graphql/fragmentPhoto.graphql.dart';
import 'package:player/graphql/photoQueries.graphql.dart';
import 'package:player/graphql/schema.graphql.dart';
import 'package:player/utils/photos/PhotoService.dart';
import 'package:player/utils/photos/PhotoUrls.dart';

import 'PhotoBrowser.dart';
import 'PhotoUi.dart';

/// A folder of the tree the server's flat folder list describes.
@visibleForTesting
class PhotoFolderNode {
  PhotoFolderNode(this.directoryId, this.path);

  final String directoryId;

  /// Relative to the directory root; "" for the root itself.
  final String path;

  /// Photos directly in this folder.
  int ownCount = 0;

  /// Photos in this folder and everything below it.
  int totalCount = 0;
  Fragment$fragmentPhoto? cover;
  final List<PhotoFolderNode> children = [];

  String get name => path.isEmpty ? '' : path.substring(path.lastIndexOf('/') + 1);
}

/// Builds the folder tree. The server only lists folders that hold photos
/// themselves; the levels in between (`anna/2024` when only `anna/2024/05`
/// has photos) are made up here so the tree can be walked.
@visibleForTesting
List<PhotoFolderNode> buildPhotoFolderTree(List<Query$photoFolders$photoFolders> folders) {
  final nodes = <String, PhotoFolderNode>{};
  final roots = <PhotoFolderNode>[];
  PhotoFolderNode nodeFor(String directoryId, String path) {
    final key = '$directoryId\n$path';
    final existing = nodes[key];
    if (existing != null) return existing;
    final node = nodes[key] = PhotoFolderNode(directoryId, path);
    final slash = path.lastIndexOf('/');
    if (path.isEmpty) {
      roots.add(node);
    } else {
      nodeFor(directoryId, slash < 0 ? '' : path.substring(0, slash)).children.add(node);
    }
    return node;
  }

  for (final folder in folders) {
    final node = nodeFor(folder.directoryId, folder.path);
    node.ownCount = folder.count;
    node.cover = folder.cover;
    // The count and a cover bubble up to every ancestor.
    var path = folder.path;
    while (true) {
      final ancestor = nodeFor(folder.directoryId, path);
      ancestor.totalCount += folder.count;
      ancestor.cover ??= folder.cover;
      if (path.isEmpty) break;
      final slash = path.lastIndexOf('/');
      path = slash < 0 ? '' : path.substring(0, slash);
    }
  }
  for (final node in nodes.values) {
    node.children.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
  }
  return roots;
}

/// Browses photos the way they lie on disk. The user's own folder tree by
/// default; a switch shows the folders shared with everybody.
class PhotoFoldersView extends StatefulWidget {
  const PhotoFoldersView({super.key, required this.serverName, this.service});

  final String serverName;
  final PhotoService? service;

  @override
  State<PhotoFoldersView> createState() => _PhotoFoldersViewState();
}

class _PhotoFoldersViewState extends State<PhotoFoldersView> {
  late final PhotoService _service = widget.service ?? PhotoService.instance;
  Enum$PhotoScope _scope = Enum$PhotoScope.MINE;
  late Future<List<Query$photoFolders$photoFolders>> _folders;

  /// The folder being looked at; null = the top.
  PhotoFolderNode? _current;
  final List<PhotoFolderNode> _trail = [];

  @override
  void initState() {
    super.initState();
    _folders = _service.folders(widget.serverName, _scope);
  }

  void _load(Enum$PhotoScope scope) {
    setState(() {
      _scope = scope;
      _current = null;
      _trail.clear();
      _folders = _service.folders(widget.serverName, scope);
    });
  }

  void _enter(PhotoFolderNode node) => setState(() {
        if (_current != null) _trail.add(_current!);
        _current = node;
      });

  void _up() => setState(() => _current = _trail.isEmpty ? null : _trail.removeLast());

  @override
  Widget build(BuildContext context) {
    final loc = photoLoc(context);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
          child: Row(
            children: [
              if (_current != null)
                IconButton(
                  key: const ValueKey('photo-folder-up'),
                  icon: const Icon(Icons.arrow_upward),
                  tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                  onPressed: _up,
                ),
              Expanded(
                child: Text(
                  _current == null ? '' : _current!.path,
                  key: const ValueKey('photo-folder-path'),
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ),
              SegmentedButton<Enum$PhotoScope>(
                showSelectedIcon: false,
                segments: [
                  ButtonSegment(value: Enum$PhotoScope.MINE, label: Text(loc.photosMine)),
                  ButtonSegment(value: Enum$PhotoScope.SHARED, label: Text(loc.photosSharedLibrary)),
                ],
                selected: {_scope},
                onSelectionChanged: (selection) => _load(selection.first),
              ),
            ],
          ),
        ),
        Expanded(
          child: FutureBuilder<List<Query$photoFolders$photoFolders>>(
            future: _folders,
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return QueryErrorView(exception: snapshot.error, onRetry: () => _load(_scope));
              }
              final folders = snapshot.data;
              if (folders == null) return const Center(child: CircularProgressIndicator());
              if (folders.isEmpty) {
                return PhotoEmptyState(icon: Icons.folder_outlined, title: loc.photosNoFolders);
              }
              return _level(context, buildPhotoFolderTree(folders));
            },
          ),
        ),
      ],
    );
  }

  Widget _level(BuildContext context, List<PhotoFolderNode> roots) {
    final current = _current;
    // At the top: the folders below the directory roots (the roots themselves
    // have no name worth showing).
    final children = current == null ? [for (final root in roots) ...root.children] : current.children;
    final looseAtTop = current == null ? roots.where((r) => r.ownCount > 0).toList() : const <PhotoFolderNode>[];
    final strip = children.isEmpty
        ? null
        : SizedBox(
            height: 132,
            child: ListView.separated(
              key: const ValueKey('photo-folder-strip'),
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              itemCount: children.length,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (context, index) => _FolderCard(
                node: children[index],
                serverName: widget.serverName,
                onTap: () => _enter(children[index]),
              ),
            ),
          );
    final hasPhotos = current != null ? current.ownCount > 0 : looseAtTop.isNotEmpty;
    final at = current ?? (looseAtTop.isNotEmpty ? looseAtTop.first : null);
    return Column(
      children: [
        ?strip,
        if (hasPhotos && at != null)
          Expanded(
            child: PhotoBrowser(
              key: ValueKey('photo-folder-${at.directoryId}-${at.path}-${_scope.name}'),
              serverName: widget.serverName,
              filter: Input$PhotoFilterInput(scope: _scope, folder: at.path, directoryId: at.directoryId),
              service: _service,
            ),
          )
        else
          const Spacer(),
      ],
    );
  }
}

class _FolderCard extends StatelessWidget {
  const _FolderCard({required this.node, required this.serverName, required this.onTap});

  final PhotoFolderNode node;
  final String serverName;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cover = node.cover;
    return TvFocusable(
      key: ValueKey('photo-folder-card-${node.path}'),
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: SizedBox(
        width: 110,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: SizedBox(
                width: 110,
                height: 74,
                child: ColoredBox(
                  color: theme.colorScheme.surfaceContainerHighest,
                  child: cover == null
                      ? Icon(Icons.folder_outlined, color: theme.colorScheme.onSurfaceVariant)
                      : ArtworkImage(
                          url: PhotoUrls.thumb(cover, serverName),
                          logicalWidth: 110,
                          fit: BoxFit.cover,
                          errorBuilder: (_) => Icon(Icons.folder_outlined, color: theme.colorScheme.onSurfaceVariant),
                        ),
                ),
              ),
            ),
            const SizedBox(height: 4),
            Text(node.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: theme.textTheme.bodyMedium),
            Text(photoLoc(context).photosPhotoCount(node.totalCount),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
          ],
        ),
        ),
      ),
    );
  }
}
