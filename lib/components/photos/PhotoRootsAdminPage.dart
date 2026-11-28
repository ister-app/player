import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:player/components/QueryErrorView.dart';
import 'package:player/graphql/me.graphql.dart';
import 'package:player/graphql/photoQueries.graphql.dart';
import 'package:player/utils/ClientManager.dart';
import 'package:player/utils/SharingSettingsService.dart';
import 'package:player/utils/photos/PhotoService.dart';

import 'PhotoUi.dart';

/// Admin: who each top-level folder of the photo libraries belongs to. A
/// scanned folder starts unassigned, and unassigned means nobody sees it — so
/// after the first scan this is where photos get their owner.
class PhotoRootsAdminPage extends StatefulWidget {
  const PhotoRootsAdminPage({super.key, required this.serverName, this.service, this.loadUsers});

  final String serverName;
  final PhotoService? service;

  /// Everyone a folder can be given to, the admin included; injectable for tests.
  final Future<List<ShareableUser>> Function()? loadUsers;

  @override
  State<PhotoRootsAdminPage> createState() => _PhotoRootsAdminPageState();
}

class _PhotoRootsAdminPageState extends State<PhotoRootsAdminPage> {
  late final PhotoService _service = widget.service ?? PhotoService.instance;
  late Future<List<Query$photoRoots$photoRoots>> _roots = _service.roots(widget.serverName);
  List<ShareableUser> _users = const [];
  String? _busyRoot;

  @override
  void initState() {
    super.initState();
    _loadUsers();
  }

  Future<void> _loadUsers() async {
    try {
      final users = await (widget.loadUsers?.call() ?? _everyone());
      if (mounted) setState(() => _users = users);
    } catch (_) {
      // Without the list a folder can still be shared with everybody or unassigned.
    }
  }

  /// The other users plus the admin themself (the shareable list leaves the caller out).
  Future<List<ShareableUser>> _everyone() async {
    final others = await SharingSettingsService().shareableUsers(widget.serverName);
    final client = ClientManager.getClientForUrl(widget.serverName).value;
    final result = await client.query(QueryOptions(document: documentNodeQueryme, fetchPolicy: FetchPolicy.networkOnly));
    final me = result.data == null ? null : Query$me.fromJson(result.data!).me;
    return [
      if (me != null) ShareableUser(id: me.id, name: me.name),
      ...others,
    ];
  }

  Future<void> _assign(Query$photoRoots$photoRoots root, {String? userId, bool everyone = false}) async {
    setState(() => _busyRoot = root.id);
    try {
      await _service.setRootOwner(widget.serverName, root.id, userId: userId, visibleToAll: everyone);
      if (mounted) setState(() => _roots = _service.roots(widget.serverName));
    } catch (_) {
      if (mounted) showPhotoSnack(context, photoLoc(context).photosActionFailed);
    } finally {
      if (mounted) setState(() => _busyRoot = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = photoLoc(context);
    return Scaffold(
      appBar: AppBar(title: Text(loc.photosRootsTitle)),
      body: FutureBuilder<List<Query$photoRoots$photoRoots>>(
        future: _roots,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return QueryErrorView(
              exception: snapshot.error,
              onRetry: () => setState(() => _roots = _service.roots(widget.serverName)),
            );
          }
          final roots = snapshot.data;
          if (roots == null) return const Center(child: CircularProgressIndicator());
          if (roots.isEmpty) {
            return PhotoEmptyState(icon: Icons.folder_off_outlined, title: loc.photosRootsEmpty);
          }
          return ListView(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Text(loc.photosRootsIntro, style: Theme.of(context).textTheme.bodyMedium),
              ),
              for (final root in roots) _tile(context, root),
            ],
          );
        },
      ),
    );
  }

  Widget _tile(BuildContext context, Query$photoRoots$photoRoots root) {
    final loc = photoLoc(context);
    final owner = root.owner;
    final album = root.albumName;
    final String current = album != null
        ? loc.photosRootAlbum(album)
        : owner != null
            ? (owner.name ?? owner.id)
            : root.visibleToAll
                ? loc.photosRootEveryone
                : loc.photosRootUnassigned;
    final unassigned = album == null && owner == null && !root.visibleToAll;
    return ListTile(
      key: ValueKey('photo-root-${root.id}'),
      leading: Icon(unassigned ? Icons.folder_off_outlined : Icons.folder_outlined,
          color: unassigned ? Theme.of(context).colorScheme.error : null),
      title: Text(root.name.isEmpty ? loc.photosRootLoose : root.name),
      subtitle: Text('${root.directory.name} · ${loc.photosPhotoCount(root.photoCount)}'),
      // An album's folder follows its album; there is nothing to assign.
      trailing: album != null
          ? Text(current)
          : _busyRoot == root.id
              ? const SizedBox.square(dimension: 20, child: CircularProgressIndicator(strokeWidth: 2))
              : PopupMenuButton<String>(
                  key: ValueKey('photo-root-menu-${root.id}'),
                  onSelected: (value) => switch (value) {
                    '' => _assign(root),
                    '*' => _assign(root, everyone: true),
                    _ => _assign(root, userId: value),
                  },
                  itemBuilder: (_) => [
                    for (final user in _users)
                      CheckedPopupMenuItem<String>(
                        key: ValueKey('photo-root-user-${user.id}'),
                        value: user.id,
                        checked: owner?.id == user.id,
                        child: Text(user.name ?? user.id),
                      ),
                    const PopupMenuDivider(),
                    CheckedPopupMenuItem<String>(
                        value: '*', checked: owner == null && root.visibleToAll, child: Text(loc.photosRootEveryone)),
                    CheckedPopupMenuItem<String>(value: '', checked: unassigned, child: Text(loc.photosRootUnassigned)),
                  ],
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 140),
                        child: Text(current, overflow: TextOverflow.ellipsis),
                      ),
                      const Icon(Icons.arrow_drop_down),
                    ],
                  ),
                ),
    );
  }
}
