import 'fragmentPhoto.graphql.dart';

import 'package:gql/ast.dart';

import 'schema.graphql.dart';

class Fragment$fragmentPhotoAlbum {
  Fragment$fragmentPhotoAlbum({
    required this.id,
    required this.name,
    required this.isOwner,
    this.role,
    required this.canContribute,
    required this.canManage,
    required this.photoCount,
    required this.createdAt,
    required this.owner,
    this.cover,
    required this.members,
    this.$__typename = 'PhotoAlbum',
  });

  factory Fragment$fragmentPhotoAlbum.fromJson(Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$name = json['name'];
    final l$isOwner = json['isOwner'];
    final l$role = json['role'];
    final l$canContribute = json['canContribute'];
    final l$canManage = json['canManage'];
    final l$photoCount = json['photoCount'];
    final l$createdAt = json['createdAt'];
    final l$owner = json['owner'];
    final l$cover = json['cover'];
    final l$members = json['members'];
    final l$$__typename = json['__typename'];
    return Fragment$fragmentPhotoAlbum(
      id: (l$id as String),
      name: (l$name as String),
      isOwner: (l$isOwner as bool),
      role: l$role == null
          ? null
          : fromJson$Enum$PhotoAlbumRole((l$role as String)),
      canContribute: (l$canContribute as bool),
      canManage: (l$canManage as bool),
      photoCount: (l$photoCount as int),
      createdAt: (l$createdAt as String),
      owner: Fragment$fragmentPhotoAlbum$owner.fromJson(
        (l$owner as Map<String, dynamic>),
      ),
      cover: l$cover == null
          ? null
          : Fragment$fragmentPhoto.fromJson((l$cover as Map<String, dynamic>)),
      members: (l$members as List<dynamic>)
          .map(
            (e) => Fragment$fragmentPhotoAlbum$members.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String name;

  final bool isOwner;

  final Enum$PhotoAlbumRole? role;

  final bool canContribute;

  final bool canManage;

  final int photoCount;

  final String createdAt;

  final Fragment$fragmentPhotoAlbum$owner owner;

  final Fragment$fragmentPhoto? cover;

  final List<Fragment$fragmentPhotoAlbum$members> members;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$name = name;
    _resultData['name'] = l$name;
    final l$isOwner = isOwner;
    _resultData['isOwner'] = l$isOwner;
    final l$role = role;
    _resultData['role'] = l$role == null
        ? null
        : toJson$Enum$PhotoAlbumRole(l$role);
    final l$canContribute = canContribute;
    _resultData['canContribute'] = l$canContribute;
    final l$canManage = canManage;
    _resultData['canManage'] = l$canManage;
    final l$photoCount = photoCount;
    _resultData['photoCount'] = l$photoCount;
    final l$createdAt = createdAt;
    _resultData['createdAt'] = l$createdAt;
    final l$owner = owner;
    _resultData['owner'] = l$owner.toJson();
    final l$cover = cover;
    _resultData['cover'] = l$cover?.toJson();
    final l$members = members;
    _resultData['members'] = l$members.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$name = name;
    final l$isOwner = isOwner;
    final l$role = role;
    final l$canContribute = canContribute;
    final l$canManage = canManage;
    final l$photoCount = photoCount;
    final l$createdAt = createdAt;
    final l$owner = owner;
    final l$cover = cover;
    final l$members = members;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$name,
      l$isOwner,
      l$role,
      l$canContribute,
      l$canManage,
      l$photoCount,
      l$createdAt,
      l$owner,
      l$cover,
      Object.hashAll(l$members.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$fragmentPhotoAlbum ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    final l$isOwner = isOwner;
    final lOther$isOwner = other.isOwner;
    if (l$isOwner != lOther$isOwner) {
      return false;
    }
    final l$role = role;
    final lOther$role = other.role;
    if (l$role != lOther$role) {
      return false;
    }
    final l$canContribute = canContribute;
    final lOther$canContribute = other.canContribute;
    if (l$canContribute != lOther$canContribute) {
      return false;
    }
    final l$canManage = canManage;
    final lOther$canManage = other.canManage;
    if (l$canManage != lOther$canManage) {
      return false;
    }
    final l$photoCount = photoCount;
    final lOther$photoCount = other.photoCount;
    if (l$photoCount != lOther$photoCount) {
      return false;
    }
    final l$createdAt = createdAt;
    final lOther$createdAt = other.createdAt;
    if (l$createdAt != lOther$createdAt) {
      return false;
    }
    final l$owner = owner;
    final lOther$owner = other.owner;
    if (l$owner != lOther$owner) {
      return false;
    }
    final l$cover = cover;
    final lOther$cover = other.cover;
    if (l$cover != lOther$cover) {
      return false;
    }
    final l$members = members;
    final lOther$members = other.members;
    if (l$members.length != lOther$members.length) {
      return false;
    }
    for (int i = 0; i < l$members.length; i++) {
      final l$members$entry = l$members[i];
      final lOther$members$entry = lOther$members[i];
      if (l$members$entry != lOther$members$entry) {
        return false;
      }
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Fragment$fragmentPhotoAlbum
    on Fragment$fragmentPhotoAlbum {
  CopyWith$Fragment$fragmentPhotoAlbum<Fragment$fragmentPhotoAlbum>
  get copyWith => CopyWith$Fragment$fragmentPhotoAlbum(this, (i) => i);
}

abstract class CopyWith$Fragment$fragmentPhotoAlbum<TRes> {
  factory CopyWith$Fragment$fragmentPhotoAlbum(
    Fragment$fragmentPhotoAlbum instance,
    TRes Function(Fragment$fragmentPhotoAlbum) then,
  ) = _CopyWithImpl$Fragment$fragmentPhotoAlbum;

  factory CopyWith$Fragment$fragmentPhotoAlbum.stub(TRes res) =
      _CopyWithStubImpl$Fragment$fragmentPhotoAlbum;

  TRes call({
    String? id,
    String? name,
    bool? isOwner,
    Enum$PhotoAlbumRole? role,
    bool? canContribute,
    bool? canManage,
    int? photoCount,
    String? createdAt,
    Fragment$fragmentPhotoAlbum$owner? owner,
    Fragment$fragmentPhoto? cover,
    List<Fragment$fragmentPhotoAlbum$members>? members,
    String? $__typename,
  });
  CopyWith$Fragment$fragmentPhotoAlbum$owner<TRes> get owner;
  CopyWith$Fragment$fragmentPhoto<TRes> get cover;
  TRes members(
    Iterable<Fragment$fragmentPhotoAlbum$members> Function(
      Iterable<
        CopyWith$Fragment$fragmentPhotoAlbum$members<
          Fragment$fragmentPhotoAlbum$members
        >
      >,
    )
    _fn,
  );
}

class _CopyWithImpl$Fragment$fragmentPhotoAlbum<TRes>
    implements CopyWith$Fragment$fragmentPhotoAlbum<TRes> {
  _CopyWithImpl$Fragment$fragmentPhotoAlbum(this._instance, this._then);

  final Fragment$fragmentPhotoAlbum _instance;

  final TRes Function(Fragment$fragmentPhotoAlbum) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? name = _undefined,
    Object? isOwner = _undefined,
    Object? role = _undefined,
    Object? canContribute = _undefined,
    Object? canManage = _undefined,
    Object? photoCount = _undefined,
    Object? createdAt = _undefined,
    Object? owner = _undefined,
    Object? cover = _undefined,
    Object? members = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Fragment$fragmentPhotoAlbum(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      name: name == _undefined || name == null
          ? _instance.name
          : (name as String),
      isOwner: isOwner == _undefined || isOwner == null
          ? _instance.isOwner
          : (isOwner as bool),
      role: role == _undefined
          ? _instance.role
          : (role as Enum$PhotoAlbumRole?),
      canContribute: canContribute == _undefined || canContribute == null
          ? _instance.canContribute
          : (canContribute as bool),
      canManage: canManage == _undefined || canManage == null
          ? _instance.canManage
          : (canManage as bool),
      photoCount: photoCount == _undefined || photoCount == null
          ? _instance.photoCount
          : (photoCount as int),
      createdAt: createdAt == _undefined || createdAt == null
          ? _instance.createdAt
          : (createdAt as String),
      owner: owner == _undefined || owner == null
          ? _instance.owner
          : (owner as Fragment$fragmentPhotoAlbum$owner),
      cover: cover == _undefined
          ? _instance.cover
          : (cover as Fragment$fragmentPhoto?),
      members: members == _undefined || members == null
          ? _instance.members
          : (members as List<Fragment$fragmentPhotoAlbum$members>),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Fragment$fragmentPhotoAlbum$owner<TRes> get owner {
    final local$owner = _instance.owner;
    return CopyWith$Fragment$fragmentPhotoAlbum$owner(
      local$owner,
      (e) => call(owner: e),
    );
  }

  CopyWith$Fragment$fragmentPhoto<TRes> get cover {
    final local$cover = _instance.cover;
    return local$cover == null
        ? CopyWith$Fragment$fragmentPhoto.stub(_then(_instance))
        : CopyWith$Fragment$fragmentPhoto(local$cover, (e) => call(cover: e));
  }

  TRes members(
    Iterable<Fragment$fragmentPhotoAlbum$members> Function(
      Iterable<
        CopyWith$Fragment$fragmentPhotoAlbum$members<
          Fragment$fragmentPhotoAlbum$members
        >
      >,
    )
    _fn,
  ) => call(
    members: _fn(
      _instance.members.map(
        (e) => CopyWith$Fragment$fragmentPhotoAlbum$members(e, (i) => i),
      ),
    ).toList(),
  );
}

class _CopyWithStubImpl$Fragment$fragmentPhotoAlbum<TRes>
    implements CopyWith$Fragment$fragmentPhotoAlbum<TRes> {
  _CopyWithStubImpl$Fragment$fragmentPhotoAlbum(this._res);

  TRes _res;

  call({
    String? id,
    String? name,
    bool? isOwner,
    Enum$PhotoAlbumRole? role,
    bool? canContribute,
    bool? canManage,
    int? photoCount,
    String? createdAt,
    Fragment$fragmentPhotoAlbum$owner? owner,
    Fragment$fragmentPhoto? cover,
    List<Fragment$fragmentPhotoAlbum$members>? members,
    String? $__typename,
  }) => _res;

  CopyWith$Fragment$fragmentPhotoAlbum$owner<TRes> get owner =>
      CopyWith$Fragment$fragmentPhotoAlbum$owner.stub(_res);

  CopyWith$Fragment$fragmentPhoto<TRes> get cover =>
      CopyWith$Fragment$fragmentPhoto.stub(_res);

  members(_fn) => _res;
}

const fragmentDefinitionfragmentPhotoAlbum = FragmentDefinitionNode(
  name: NameNode(value: 'fragmentPhotoAlbum'),
  typeCondition: TypeConditionNode(
    on: NamedTypeNode(name: NameNode(value: 'PhotoAlbum'), isNonNull: false),
  ),
  directives: [],
  selectionSet: SelectionSetNode(
    selections: [
      FieldNode(
        name: NameNode(value: 'id'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'name'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'isOwner'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'role'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'canContribute'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'canManage'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'photoCount'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'createdAt'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'owner'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: SelectionSetNode(
          selections: [
            FieldNode(
              name: NameNode(value: 'id'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: null,
            ),
            FieldNode(
              name: NameNode(value: 'name'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: null,
            ),
            FieldNode(
              name: NameNode(value: '__typename'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: null,
            ),
          ],
        ),
      ),
      FieldNode(
        name: NameNode(value: 'cover'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: SelectionSetNode(
          selections: [
            FragmentSpreadNode(
              name: NameNode(value: 'fragmentPhoto'),
              directives: [],
            ),
            FieldNode(
              name: NameNode(value: '__typename'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: null,
            ),
          ],
        ),
      ),
      FieldNode(
        name: NameNode(value: 'members'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: SelectionSetNode(
          selections: [
            FieldNode(
              name: NameNode(value: 'role'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: null,
            ),
            FieldNode(
              name: NameNode(value: 'user'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: SelectionSetNode(
                selections: [
                  FieldNode(
                    name: NameNode(value: 'id'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                  FieldNode(
                    name: NameNode(value: 'name'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                  FieldNode(
                    name: NameNode(value: '__typename'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                ],
              ),
            ),
            FieldNode(
              name: NameNode(value: '__typename'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: null,
            ),
          ],
        ),
      ),
      FieldNode(
        name: NameNode(value: '__typename'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
    ],
  ),
);
const documentNodeFragmentfragmentPhotoAlbum = DocumentNode(
  definitions: [
    fragmentDefinitionfragmentPhotoAlbum,
    fragmentDefinitionfragmentPhoto,
  ],
);

class Fragment$fragmentPhotoAlbum$owner {
  Fragment$fragmentPhotoAlbum$owner({
    required this.id,
    this.name,
    this.$__typename = 'ShareableUser',
  });

  factory Fragment$fragmentPhotoAlbum$owner.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$name = json['name'];
    final l$$__typename = json['__typename'];
    return Fragment$fragmentPhotoAlbum$owner(
      id: (l$id as String),
      name: (l$name as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String? name;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$name = name;
    _resultData['name'] = l$name;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$name = name;
    final l$$__typename = $__typename;
    return Object.hashAll([l$id, l$name, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$fragmentPhotoAlbum$owner ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Fragment$fragmentPhotoAlbum$owner
    on Fragment$fragmentPhotoAlbum$owner {
  CopyWith$Fragment$fragmentPhotoAlbum$owner<Fragment$fragmentPhotoAlbum$owner>
  get copyWith => CopyWith$Fragment$fragmentPhotoAlbum$owner(this, (i) => i);
}

abstract class CopyWith$Fragment$fragmentPhotoAlbum$owner<TRes> {
  factory CopyWith$Fragment$fragmentPhotoAlbum$owner(
    Fragment$fragmentPhotoAlbum$owner instance,
    TRes Function(Fragment$fragmentPhotoAlbum$owner) then,
  ) = _CopyWithImpl$Fragment$fragmentPhotoAlbum$owner;

  factory CopyWith$Fragment$fragmentPhotoAlbum$owner.stub(TRes res) =
      _CopyWithStubImpl$Fragment$fragmentPhotoAlbum$owner;

  TRes call({String? id, String? name, String? $__typename});
}

class _CopyWithImpl$Fragment$fragmentPhotoAlbum$owner<TRes>
    implements CopyWith$Fragment$fragmentPhotoAlbum$owner<TRes> {
  _CopyWithImpl$Fragment$fragmentPhotoAlbum$owner(this._instance, this._then);

  final Fragment$fragmentPhotoAlbum$owner _instance;

  final TRes Function(Fragment$fragmentPhotoAlbum$owner) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? name = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Fragment$fragmentPhotoAlbum$owner(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      name: name == _undefined ? _instance.name : (name as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Fragment$fragmentPhotoAlbum$owner<TRes>
    implements CopyWith$Fragment$fragmentPhotoAlbum$owner<TRes> {
  _CopyWithStubImpl$Fragment$fragmentPhotoAlbum$owner(this._res);

  TRes _res;

  call({String? id, String? name, String? $__typename}) => _res;
}

class Fragment$fragmentPhotoAlbum$members {
  Fragment$fragmentPhotoAlbum$members({
    required this.role,
    required this.user,
    this.$__typename = 'PhotoAlbumMember',
  });

  factory Fragment$fragmentPhotoAlbum$members.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$role = json['role'];
    final l$user = json['user'];
    final l$$__typename = json['__typename'];
    return Fragment$fragmentPhotoAlbum$members(
      role: fromJson$Enum$PhotoAlbumRole((l$role as String)),
      user: Fragment$fragmentPhotoAlbum$members$user.fromJson(
        (l$user as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Enum$PhotoAlbumRole role;

  final Fragment$fragmentPhotoAlbum$members$user user;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$role = role;
    _resultData['role'] = toJson$Enum$PhotoAlbumRole(l$role);
    final l$user = user;
    _resultData['user'] = l$user.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$role = role;
    final l$user = user;
    final l$$__typename = $__typename;
    return Object.hashAll([l$role, l$user, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$fragmentPhotoAlbum$members ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$role = role;
    final lOther$role = other.role;
    if (l$role != lOther$role) {
      return false;
    }
    final l$user = user;
    final lOther$user = other.user;
    if (l$user != lOther$user) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Fragment$fragmentPhotoAlbum$members
    on Fragment$fragmentPhotoAlbum$members {
  CopyWith$Fragment$fragmentPhotoAlbum$members<
    Fragment$fragmentPhotoAlbum$members
  >
  get copyWith => CopyWith$Fragment$fragmentPhotoAlbum$members(this, (i) => i);
}

abstract class CopyWith$Fragment$fragmentPhotoAlbum$members<TRes> {
  factory CopyWith$Fragment$fragmentPhotoAlbum$members(
    Fragment$fragmentPhotoAlbum$members instance,
    TRes Function(Fragment$fragmentPhotoAlbum$members) then,
  ) = _CopyWithImpl$Fragment$fragmentPhotoAlbum$members;

  factory CopyWith$Fragment$fragmentPhotoAlbum$members.stub(TRes res) =
      _CopyWithStubImpl$Fragment$fragmentPhotoAlbum$members;

  TRes call({
    Enum$PhotoAlbumRole? role,
    Fragment$fragmentPhotoAlbum$members$user? user,
    String? $__typename,
  });
  CopyWith$Fragment$fragmentPhotoAlbum$members$user<TRes> get user;
}

class _CopyWithImpl$Fragment$fragmentPhotoAlbum$members<TRes>
    implements CopyWith$Fragment$fragmentPhotoAlbum$members<TRes> {
  _CopyWithImpl$Fragment$fragmentPhotoAlbum$members(this._instance, this._then);

  final Fragment$fragmentPhotoAlbum$members _instance;

  final TRes Function(Fragment$fragmentPhotoAlbum$members) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? role = _undefined,
    Object? user = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Fragment$fragmentPhotoAlbum$members(
      role: role == _undefined || role == null
          ? _instance.role
          : (role as Enum$PhotoAlbumRole),
      user: user == _undefined || user == null
          ? _instance.user
          : (user as Fragment$fragmentPhotoAlbum$members$user),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Fragment$fragmentPhotoAlbum$members$user<TRes> get user {
    final local$user = _instance.user;
    return CopyWith$Fragment$fragmentPhotoAlbum$members$user(
      local$user,
      (e) => call(user: e),
    );
  }
}

class _CopyWithStubImpl$Fragment$fragmentPhotoAlbum$members<TRes>
    implements CopyWith$Fragment$fragmentPhotoAlbum$members<TRes> {
  _CopyWithStubImpl$Fragment$fragmentPhotoAlbum$members(this._res);

  TRes _res;

  call({
    Enum$PhotoAlbumRole? role,
    Fragment$fragmentPhotoAlbum$members$user? user,
    String? $__typename,
  }) => _res;

  CopyWith$Fragment$fragmentPhotoAlbum$members$user<TRes> get user =>
      CopyWith$Fragment$fragmentPhotoAlbum$members$user.stub(_res);
}

class Fragment$fragmentPhotoAlbum$members$user {
  Fragment$fragmentPhotoAlbum$members$user({
    required this.id,
    this.name,
    this.$__typename = 'ShareableUser',
  });

  factory Fragment$fragmentPhotoAlbum$members$user.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$name = json['name'];
    final l$$__typename = json['__typename'];
    return Fragment$fragmentPhotoAlbum$members$user(
      id: (l$id as String),
      name: (l$name as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String? name;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$name = name;
    _resultData['name'] = l$name;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$name = name;
    final l$$__typename = $__typename;
    return Object.hashAll([l$id, l$name, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$fragmentPhotoAlbum$members$user ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Fragment$fragmentPhotoAlbum$members$user
    on Fragment$fragmentPhotoAlbum$members$user {
  CopyWith$Fragment$fragmentPhotoAlbum$members$user<
    Fragment$fragmentPhotoAlbum$members$user
  >
  get copyWith =>
      CopyWith$Fragment$fragmentPhotoAlbum$members$user(this, (i) => i);
}

abstract class CopyWith$Fragment$fragmentPhotoAlbum$members$user<TRes> {
  factory CopyWith$Fragment$fragmentPhotoAlbum$members$user(
    Fragment$fragmentPhotoAlbum$members$user instance,
    TRes Function(Fragment$fragmentPhotoAlbum$members$user) then,
  ) = _CopyWithImpl$Fragment$fragmentPhotoAlbum$members$user;

  factory CopyWith$Fragment$fragmentPhotoAlbum$members$user.stub(TRes res) =
      _CopyWithStubImpl$Fragment$fragmentPhotoAlbum$members$user;

  TRes call({String? id, String? name, String? $__typename});
}

class _CopyWithImpl$Fragment$fragmentPhotoAlbum$members$user<TRes>
    implements CopyWith$Fragment$fragmentPhotoAlbum$members$user<TRes> {
  _CopyWithImpl$Fragment$fragmentPhotoAlbum$members$user(
    this._instance,
    this._then,
  );

  final Fragment$fragmentPhotoAlbum$members$user _instance;

  final TRes Function(Fragment$fragmentPhotoAlbum$members$user) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? name = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Fragment$fragmentPhotoAlbum$members$user(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      name: name == _undefined ? _instance.name : (name as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Fragment$fragmentPhotoAlbum$members$user<TRes>
    implements CopyWith$Fragment$fragmentPhotoAlbum$members$user<TRes> {
  _CopyWithStubImpl$Fragment$fragmentPhotoAlbum$members$user(this._res);

  TRes _res;

  call({String? id, String? name, String? $__typename}) => _res;
}
