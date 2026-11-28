import 'package:material_ui/material_ui.dart';
import 'package:player/graphql/fragmentPhotoAlbum.graphql.dart';
import 'package:player/graphql/schema.graphql.dart';
import 'package:player/utils/SharingSettingsService.dart';
import 'package:player/utils/photos/PhotoService.dart';

import 'PhotoUi.dart';

/// Asks for an album name; null when cancelled.
Future<String?> showPhotoAlbumNameDialog(BuildContext context, {String? initial, required String title}) {
  final loc = photoLoc(context);
  final controller = TextEditingController(text: initial ?? '');
  return showDialog<String>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(title),
      content: TextField(
        key: const ValueKey('photo-album-name'),
        controller: controller,
        autofocus: true,
        textCapitalization: TextCapitalization.sentences,
        decoration: InputDecoration(labelText: loc.photosAlbumName),
        onSubmitted: (value) => Navigator.of(dialogContext).pop(value.trim()),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(),
          child: Text(MaterialLocalizations.of(dialogContext).cancelButtonLabel),
        ),
        FilledButton(
          key: const ValueKey('photo-album-name-ok'),
          onPressed: () => Navigator.of(dialogContext).pop(controller.text.trim()),
          child: Text(initial == null ? loc.photosCreate : MaterialLocalizations.of(dialogContext).okButtonLabel),
        ),
      ],
    ),
  ).then((value) => value == null || value.isEmpty ? null : value);
}

/// Lets the user pick one of their albums (or make a new one) and adds
/// [photoIds] to it. Returns the album they went to, null when dismissed.
Future<Fragment$fragmentPhotoAlbum?> showAddToAlbumSheet(
  BuildContext context, {
  required String serverName,
  required List<String> photoIds,
  PhotoService? service,
}) {
  return showModalBottomSheet<Fragment$fragmentPhotoAlbum>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (_) => _AddToAlbumSheet(
      serverName: serverName,
      photoIds: photoIds,
      service: service ?? PhotoService.instance,
    ),
  );
}

class _AddToAlbumSheet extends StatefulWidget {
  const _AddToAlbumSheet({required this.serverName, required this.photoIds, required this.service});

  final String serverName;
  final List<String> photoIds;
  final PhotoService service;

  @override
  State<_AddToAlbumSheet> createState() => _AddToAlbumSheetState();
}

class _AddToAlbumSheetState extends State<_AddToAlbumSheet> {
  late Future<List<Fragment$fragmentPhotoAlbum>> _albums = widget.service.albums(widget.serverName);
  bool _busy = false;

  Future<void> _add(Fragment$fragmentPhotoAlbum album) async {
    if (_busy) return;
    setState(() => _busy = true);
    await _addTo(album);
  }

  /// The second half of both paths; `_busy` is already set by the caller, so
  /// it must not be checked here (creating an album sets it before adding).
  Future<void> _addTo(Fragment$fragmentPhotoAlbum album) async {
    try {
      await widget.service.addToAlbum(widget.serverName, album.id, widget.photoIds);
      if (mounted) Navigator.of(context).pop(album);
    } catch (_) {
      if (!mounted) return;
      setState(() => _busy = false);
      showPhotoSnack(context, photoLoc(context).photosActionFailed);
    }
  }

  Future<void> _createAndAdd() async {
    final loc = photoLoc(context);
    final name = await showPhotoAlbumNameDialog(context, title: loc.photosNewAlbum);
    if (name == null || !mounted) return;
    setState(() => _busy = true);
    try {
      final album = await widget.service.createAlbum(widget.serverName, name);
      await _addTo(album);
    } catch (_) {
      if (!mounted) return;
      setState(() => _busy = false);
      showPhotoSnack(context, loc.photosActionFailed);
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = photoLoc(context);
    return SafeArea(
      child: FutureBuilder<List<Fragment$fragmentPhotoAlbum>>(
        future: _albums,
        builder: (context, snapshot) {
          // Only the albums the user may add to; a viewer's albums are not offered.
          final albums = (snapshot.data ?? const <Fragment$fragmentPhotoAlbum>[])
              .where((album) => album.canContribute)
              .toList();
          return ConstrainedBox(
            constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.7),
            child: ListView(
              shrinkWrap: true,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                  child: Text(loc.photosAddToAlbum, style: Theme.of(context).textTheme.titleLarge),
                ),
                ListTile(
                  key: const ValueKey('photo-add-new-album'),
                  leading: const Icon(Icons.add),
                  title: Text(loc.photosNewAlbum),
                  enabled: !_busy,
                  onTap: _createAndAdd,
                ),
                if (snapshot.connectionState != ConnectionState.done)
                  const Padding(
                    padding: EdgeInsets.all(24),
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (snapshot.hasError)
                  ListTile(
                    leading: const Icon(Icons.error_outline),
                    title: Text(loc.photosActionFailed),
                    onTap: () => setState(() => _albums = widget.service.albums(widget.serverName)),
                  )
                else
                  for (final album in albums)
                    ListTile(
                      key: ValueKey('photo-add-album-${album.id}'),
                      leading: Icon(album.members.isEmpty && album.isOwner
                          ? Icons.photo_album_outlined
                          : Icons.folder_shared_outlined),
                      title: Text(album.name),
                      subtitle: Text(loc.photosPhotoCount(album.photoCount)),
                      enabled: !_busy,
                      onTap: () => _add(album),
                    ),
              ],
            ),
          );
        },
      ),
    );
  }
}

String photoRoleLabel(BuildContext context, Enum$PhotoAlbumRole role) {
  final loc = photoLoc(context);
  return switch (role) {
    Enum$PhotoAlbumRole.CONTRIBUTOR => loc.photosRoleContributor,
    Enum$PhotoAlbumRole.MANAGER => loc.photosRoleManager,
    _ => loc.photosRoleViewer,
  };
}

/// Who an album is shared with, and — for the owner and co-managers — the
/// controls to add people, change what they may do and take access away.
Future<void> showPhotoAlbumShareSheet(
  BuildContext context, {
  required String serverName,
  required String albumId,
  PhotoService? service,
  Future<List<ShareableUser>> Function()? loadUsers,
}) {
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (_) => _ShareSheet(
      serverName: serverName,
      albumId: albumId,
      service: service ?? PhotoService.instance,
      loadUsers: loadUsers,
    ),
  );
}

class _ShareSheet extends StatefulWidget {
  const _ShareSheet({required this.serverName, required this.albumId, required this.service, this.loadUsers});

  final String serverName;
  final String albumId;
  final PhotoService service;

  /// The users an album can be shared with; injectable for tests.
  final Future<List<ShareableUser>> Function()? loadUsers;

  @override
  State<_ShareSheet> createState() => _ShareSheetState();
}

class _ShareSheetState extends State<_ShareSheet> {
  Fragment$fragmentPhotoAlbum? _album;
  List<({String id, String? name})> _candidates = const [];
  Object? _error;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final album = await widget.service.album(widget.serverName, widget.albumId);
      var candidates = <({String id, String? name})>[];
      if (album != null && album.canManage) {
        candidates = await _shareableUsers();
      }
      if (!mounted) return;
      setState(() {
        _album = album;
        _candidates = candidates;
        _error = album == null ? 'gone' : null;
      });
    } catch (e) {
      if (mounted) setState(() => _error = e);
    }
  }

  Future<List<({String id, String? name})>> _shareableUsers() async {
    final users = await (widget.loadUsers?.call() ?? SharingSettingsService().shareableUsers(widget.serverName));
    return [for (final user in users) (id: user.id, name: user.name)];
  }

  Future<void> _setRole(String userId, Enum$PhotoAlbumRole? role) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await widget.service.setAlbumMember(widget.serverName, widget.albumId, userId, role);
      await _load();
      widget.service.notifyChanged();
    } catch (_) {
      if (mounted) showPhotoSnack(context, photoLoc(context).photosActionFailed);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = photoLoc(context);
    final theme = Theme.of(context);
    final album = _album;
    if (album == null) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Center(
            child: _error == null ? const CircularProgressIndicator() : Text(loc.photosActionFailed),
          ),
        ),
      );
    }
    final memberIds = {for (final member in album.members) member.user.id};
    final addable = _candidates.where((user) => !memberIds.contains(user.id) && user.id != album.owner.id).toList();
    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.8),
        child: ListView(
          shrinkWrap: true,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 4),
              child: Text(loc.photosShareAlbum, style: theme.textTheme.titleLarge),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
              child: Text(album.name, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: Text(album.owner.name ?? album.owner.id),
              trailing: Text(loc.photosAlbumOwner),
            ),
            if (album.members.isEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
                child: Text(loc.photosAlbumNotShared, style: theme.textTheme.bodyMedium),
              ),
            for (final member in album.members)
              ListTile(
                key: ValueKey('photo-member-${member.user.id}'),
                leading: const Icon(Icons.person_outline),
                title: Text(member.user.name ?? member.user.id),
                subtitle: album.canManage ? null : Text(photoRoleLabel(context, member.role)),
                trailing: album.canManage
                    ? _RoleMenu(
                        role: member.role,
                        enabled: !_busy,
                        onChanged: (role) => _setRole(member.user.id, role),
                      )
                    : null,
              ),
            if (album.canManage && addable.isNotEmpty) ...[
              const Divider(),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
                child: Text(loc.photosAddMember, style: theme.textTheme.titleSmall),
              ),
              for (final user in addable)
                ListTile(
                  key: ValueKey('photo-add-member-${user.id}'),
                  leading: const Icon(Icons.person_add_alt),
                  title: Text(user.name ?? user.id),
                  enabled: !_busy,
                  onTap: () => _setRole(user.id, Enum$PhotoAlbumRole.VIEWER),
                ),
            ],
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}

/// The role of one member as a menu; "remove access" is its last entry.
class _RoleMenu extends StatelessWidget {
  const _RoleMenu({required this.role, required this.onChanged, required this.enabled});

  final Enum$PhotoAlbumRole role;
  final bool enabled;

  /// Null = remove the member.
  final ValueChanged<Enum$PhotoAlbumRole?> onChanged;

  static const _roles = [
    Enum$PhotoAlbumRole.VIEWER,
    Enum$PhotoAlbumRole.CONTRIBUTOR,
    Enum$PhotoAlbumRole.MANAGER,
  ];

  @override
  Widget build(BuildContext context) {
    final loc = photoLoc(context);
    return PopupMenuButton<int>(
      enabled: enabled,
      onSelected: (index) => onChanged(index < _roles.length ? _roles[index] : null),
      itemBuilder: (_) => [
        for (var i = 0; i < _roles.length; i++)
          CheckedPopupMenuItem<int>(
            value: i,
            checked: _roles[i] == role,
            child: Text(photoRoleLabel(context, _roles[i])),
          ),
        const PopupMenuDivider(),
        PopupMenuItem<int>(value: _roles.length, child: Text(loc.photosRemoveMember)),
      ],
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(photoRoleLabel(context, role)),
          const Icon(Icons.arrow_drop_down),
        ],
      ),
    );
  }
}
