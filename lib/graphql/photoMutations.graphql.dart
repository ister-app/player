import 'fragmentPhoto.graphql.dart';
import 'fragmentPhotoAlbum.graphql.dart';

import 'package:gql/ast.dart';

import 'schema.graphql.dart';

class Variables$Mutation$setPhotoFavorite {
  factory Variables$Mutation$setPhotoFavorite({
    required List<String> ids,
    required bool favorite,
  }) => Variables$Mutation$setPhotoFavorite._({
    r'ids': ids,
    r'favorite': favorite,
  });

  Variables$Mutation$setPhotoFavorite._(this._$data);

  factory Variables$Mutation$setPhotoFavorite.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$ids = data['ids'];
    result$data['ids'] = (l$ids as List<dynamic>)
        .map((e) => (e as String))
        .toList();
    final l$favorite = data['favorite'];
    result$data['favorite'] = (l$favorite as bool);
    return Variables$Mutation$setPhotoFavorite._(result$data);
  }

  Map<String, dynamic> _$data;

  List<String> get ids => (_$data['ids'] as List<String>);

  bool get favorite => (_$data['favorite'] as bool);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$ids = ids;
    result$data['ids'] = l$ids.map((e) => e).toList();
    final l$favorite = favorite;
    result$data['favorite'] = l$favorite;
    return result$data;
  }

  CopyWith$Variables$Mutation$setPhotoFavorite<
    Variables$Mutation$setPhotoFavorite
  >
  get copyWith => CopyWith$Variables$Mutation$setPhotoFavorite(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$setPhotoFavorite ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$ids = ids;
    final lOther$ids = other.ids;
    if (l$ids.length != lOther$ids.length) {
      return false;
    }
    for (int i = 0; i < l$ids.length; i++) {
      final l$ids$entry = l$ids[i];
      final lOther$ids$entry = lOther$ids[i];
      if (l$ids$entry != lOther$ids$entry) {
        return false;
      }
    }
    final l$favorite = favorite;
    final lOther$favorite = other.favorite;
    if (l$favorite != lOther$favorite) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$ids = ids;
    final l$favorite = favorite;
    return Object.hashAll([Object.hashAll(l$ids.map((v) => v)), l$favorite]);
  }
}

abstract class CopyWith$Variables$Mutation$setPhotoFavorite<TRes> {
  factory CopyWith$Variables$Mutation$setPhotoFavorite(
    Variables$Mutation$setPhotoFavorite instance,
    TRes Function(Variables$Mutation$setPhotoFavorite) then,
  ) = _CopyWithImpl$Variables$Mutation$setPhotoFavorite;

  factory CopyWith$Variables$Mutation$setPhotoFavorite.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$setPhotoFavorite;

  TRes call({List<String>? ids, bool? favorite});
}

class _CopyWithImpl$Variables$Mutation$setPhotoFavorite<TRes>
    implements CopyWith$Variables$Mutation$setPhotoFavorite<TRes> {
  _CopyWithImpl$Variables$Mutation$setPhotoFavorite(this._instance, this._then);

  final Variables$Mutation$setPhotoFavorite _instance;

  final TRes Function(Variables$Mutation$setPhotoFavorite) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? ids = _undefined, Object? favorite = _undefined}) => _then(
    Variables$Mutation$setPhotoFavorite._({
      ..._instance._$data,
      if (ids != _undefined && ids != null) 'ids': (ids as List<String>),
      if (favorite != _undefined && favorite != null)
        'favorite': (favorite as bool),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$setPhotoFavorite<TRes>
    implements CopyWith$Variables$Mutation$setPhotoFavorite<TRes> {
  _CopyWithStubImpl$Variables$Mutation$setPhotoFavorite(this._res);

  TRes _res;

  call({List<String>? ids, bool? favorite}) => _res;
}

class Mutation$setPhotoFavorite {
  Mutation$setPhotoFavorite({
    required this.setPhotoFavorite,
    this.$__typename = 'Mutation',
  });

  factory Mutation$setPhotoFavorite.fromJson(Map<String, dynamic> json) {
    final l$setPhotoFavorite = json['setPhotoFavorite'];
    final l$$__typename = json['__typename'];
    return Mutation$setPhotoFavorite(
      setPhotoFavorite: (l$setPhotoFavorite as int),
      $__typename: (l$$__typename as String),
    );
  }

  final int setPhotoFavorite;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$setPhotoFavorite = setPhotoFavorite;
    _resultData['setPhotoFavorite'] = l$setPhotoFavorite;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$setPhotoFavorite = setPhotoFavorite;
    final l$$__typename = $__typename;
    return Object.hashAll([l$setPhotoFavorite, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$setPhotoFavorite ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$setPhotoFavorite = setPhotoFavorite;
    final lOther$setPhotoFavorite = other.setPhotoFavorite;
    if (l$setPhotoFavorite != lOther$setPhotoFavorite) {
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

extension UtilityExtension$Mutation$setPhotoFavorite
    on Mutation$setPhotoFavorite {
  CopyWith$Mutation$setPhotoFavorite<Mutation$setPhotoFavorite> get copyWith =>
      CopyWith$Mutation$setPhotoFavorite(this, (i) => i);
}

abstract class CopyWith$Mutation$setPhotoFavorite<TRes> {
  factory CopyWith$Mutation$setPhotoFavorite(
    Mutation$setPhotoFavorite instance,
    TRes Function(Mutation$setPhotoFavorite) then,
  ) = _CopyWithImpl$Mutation$setPhotoFavorite;

  factory CopyWith$Mutation$setPhotoFavorite.stub(TRes res) =
      _CopyWithStubImpl$Mutation$setPhotoFavorite;

  TRes call({int? setPhotoFavorite, String? $__typename});
}

class _CopyWithImpl$Mutation$setPhotoFavorite<TRes>
    implements CopyWith$Mutation$setPhotoFavorite<TRes> {
  _CopyWithImpl$Mutation$setPhotoFavorite(this._instance, this._then);

  final Mutation$setPhotoFavorite _instance;

  final TRes Function(Mutation$setPhotoFavorite) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? setPhotoFavorite = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$setPhotoFavorite(
      setPhotoFavorite:
          setPhotoFavorite == _undefined || setPhotoFavorite == null
          ? _instance.setPhotoFavorite
          : (setPhotoFavorite as int),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$setPhotoFavorite<TRes>
    implements CopyWith$Mutation$setPhotoFavorite<TRes> {
  _CopyWithStubImpl$Mutation$setPhotoFavorite(this._res);

  TRes _res;

  call({int? setPhotoFavorite, String? $__typename}) => _res;
}

const documentNodeMutationsetPhotoFavorite = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'setPhotoFavorite'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'ids')),
          type: ListTypeNode(
            type: NamedTypeNode(name: NameNode(value: 'ID'), isNonNull: true),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'favorite')),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'setPhotoFavorite'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'ids'),
                value: VariableNode(name: NameNode(value: 'ids')),
              ),
              ArgumentNode(
                name: NameNode(value: 'favorite'),
                value: VariableNode(name: NameNode(value: 'favorite')),
              ),
            ],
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
  ],
);

class Variables$Mutation$trashPhotos {
  factory Variables$Mutation$trashPhotos({required List<String> ids}) =>
      Variables$Mutation$trashPhotos._({r'ids': ids});

  Variables$Mutation$trashPhotos._(this._$data);

  factory Variables$Mutation$trashPhotos.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$ids = data['ids'];
    result$data['ids'] = (l$ids as List<dynamic>)
        .map((e) => (e as String))
        .toList();
    return Variables$Mutation$trashPhotos._(result$data);
  }

  Map<String, dynamic> _$data;

  List<String> get ids => (_$data['ids'] as List<String>);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$ids = ids;
    result$data['ids'] = l$ids.map((e) => e).toList();
    return result$data;
  }

  CopyWith$Variables$Mutation$trashPhotos<Variables$Mutation$trashPhotos>
  get copyWith => CopyWith$Variables$Mutation$trashPhotos(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$trashPhotos ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$ids = ids;
    final lOther$ids = other.ids;
    if (l$ids.length != lOther$ids.length) {
      return false;
    }
    for (int i = 0; i < l$ids.length; i++) {
      final l$ids$entry = l$ids[i];
      final lOther$ids$entry = lOther$ids[i];
      if (l$ids$entry != lOther$ids$entry) {
        return false;
      }
    }
    return true;
  }

  @override
  int get hashCode {
    final l$ids = ids;
    return Object.hashAll([Object.hashAll(l$ids.map((v) => v))]);
  }
}

abstract class CopyWith$Variables$Mutation$trashPhotos<TRes> {
  factory CopyWith$Variables$Mutation$trashPhotos(
    Variables$Mutation$trashPhotos instance,
    TRes Function(Variables$Mutation$trashPhotos) then,
  ) = _CopyWithImpl$Variables$Mutation$trashPhotos;

  factory CopyWith$Variables$Mutation$trashPhotos.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$trashPhotos;

  TRes call({List<String>? ids});
}

class _CopyWithImpl$Variables$Mutation$trashPhotos<TRes>
    implements CopyWith$Variables$Mutation$trashPhotos<TRes> {
  _CopyWithImpl$Variables$Mutation$trashPhotos(this._instance, this._then);

  final Variables$Mutation$trashPhotos _instance;

  final TRes Function(Variables$Mutation$trashPhotos) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? ids = _undefined}) => _then(
    Variables$Mutation$trashPhotos._({
      ..._instance._$data,
      if (ids != _undefined && ids != null) 'ids': (ids as List<String>),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$trashPhotos<TRes>
    implements CopyWith$Variables$Mutation$trashPhotos<TRes> {
  _CopyWithStubImpl$Variables$Mutation$trashPhotos(this._res);

  TRes _res;

  call({List<String>? ids}) => _res;
}

class Mutation$trashPhotos {
  Mutation$trashPhotos({
    required this.trashPhotos,
    this.$__typename = 'Mutation',
  });

  factory Mutation$trashPhotos.fromJson(Map<String, dynamic> json) {
    final l$trashPhotos = json['trashPhotos'];
    final l$$__typename = json['__typename'];
    return Mutation$trashPhotos(
      trashPhotos: (l$trashPhotos as List<dynamic>)
          .map((e) => (e as String))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<String> trashPhotos;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$trashPhotos = trashPhotos;
    _resultData['trashPhotos'] = l$trashPhotos.map((e) => e).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$trashPhotos = trashPhotos;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$trashPhotos.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$trashPhotos || runtimeType != other.runtimeType) {
      return false;
    }
    final l$trashPhotos = trashPhotos;
    final lOther$trashPhotos = other.trashPhotos;
    if (l$trashPhotos.length != lOther$trashPhotos.length) {
      return false;
    }
    for (int i = 0; i < l$trashPhotos.length; i++) {
      final l$trashPhotos$entry = l$trashPhotos[i];
      final lOther$trashPhotos$entry = lOther$trashPhotos[i];
      if (l$trashPhotos$entry != lOther$trashPhotos$entry) {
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

extension UtilityExtension$Mutation$trashPhotos on Mutation$trashPhotos {
  CopyWith$Mutation$trashPhotos<Mutation$trashPhotos> get copyWith =>
      CopyWith$Mutation$trashPhotos(this, (i) => i);
}

abstract class CopyWith$Mutation$trashPhotos<TRes> {
  factory CopyWith$Mutation$trashPhotos(
    Mutation$trashPhotos instance,
    TRes Function(Mutation$trashPhotos) then,
  ) = _CopyWithImpl$Mutation$trashPhotos;

  factory CopyWith$Mutation$trashPhotos.stub(TRes res) =
      _CopyWithStubImpl$Mutation$trashPhotos;

  TRes call({List<String>? trashPhotos, String? $__typename});
}

class _CopyWithImpl$Mutation$trashPhotos<TRes>
    implements CopyWith$Mutation$trashPhotos<TRes> {
  _CopyWithImpl$Mutation$trashPhotos(this._instance, this._then);

  final Mutation$trashPhotos _instance;

  final TRes Function(Mutation$trashPhotos) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? trashPhotos = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$trashPhotos(
      trashPhotos: trashPhotos == _undefined || trashPhotos == null
          ? _instance.trashPhotos
          : (trashPhotos as List<String>),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$trashPhotos<TRes>
    implements CopyWith$Mutation$trashPhotos<TRes> {
  _CopyWithStubImpl$Mutation$trashPhotos(this._res);

  TRes _res;

  call({List<String>? trashPhotos, String? $__typename}) => _res;
}

const documentNodeMutationtrashPhotos = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'trashPhotos'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'ids')),
          type: ListTypeNode(
            type: NamedTypeNode(name: NameNode(value: 'ID'), isNonNull: true),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'trashPhotos'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'ids'),
                value: VariableNode(name: NameNode(value: 'ids')),
              ),
            ],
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
  ],
);

class Variables$Mutation$restorePhotos {
  factory Variables$Mutation$restorePhotos({required List<String> ids}) =>
      Variables$Mutation$restorePhotos._({r'ids': ids});

  Variables$Mutation$restorePhotos._(this._$data);

  factory Variables$Mutation$restorePhotos.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$ids = data['ids'];
    result$data['ids'] = (l$ids as List<dynamic>)
        .map((e) => (e as String))
        .toList();
    return Variables$Mutation$restorePhotos._(result$data);
  }

  Map<String, dynamic> _$data;

  List<String> get ids => (_$data['ids'] as List<String>);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$ids = ids;
    result$data['ids'] = l$ids.map((e) => e).toList();
    return result$data;
  }

  CopyWith$Variables$Mutation$restorePhotos<Variables$Mutation$restorePhotos>
  get copyWith => CopyWith$Variables$Mutation$restorePhotos(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$restorePhotos ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$ids = ids;
    final lOther$ids = other.ids;
    if (l$ids.length != lOther$ids.length) {
      return false;
    }
    for (int i = 0; i < l$ids.length; i++) {
      final l$ids$entry = l$ids[i];
      final lOther$ids$entry = lOther$ids[i];
      if (l$ids$entry != lOther$ids$entry) {
        return false;
      }
    }
    return true;
  }

  @override
  int get hashCode {
    final l$ids = ids;
    return Object.hashAll([Object.hashAll(l$ids.map((v) => v))]);
  }
}

abstract class CopyWith$Variables$Mutation$restorePhotos<TRes> {
  factory CopyWith$Variables$Mutation$restorePhotos(
    Variables$Mutation$restorePhotos instance,
    TRes Function(Variables$Mutation$restorePhotos) then,
  ) = _CopyWithImpl$Variables$Mutation$restorePhotos;

  factory CopyWith$Variables$Mutation$restorePhotos.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$restorePhotos;

  TRes call({List<String>? ids});
}

class _CopyWithImpl$Variables$Mutation$restorePhotos<TRes>
    implements CopyWith$Variables$Mutation$restorePhotos<TRes> {
  _CopyWithImpl$Variables$Mutation$restorePhotos(this._instance, this._then);

  final Variables$Mutation$restorePhotos _instance;

  final TRes Function(Variables$Mutation$restorePhotos) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? ids = _undefined}) => _then(
    Variables$Mutation$restorePhotos._({
      ..._instance._$data,
      if (ids != _undefined && ids != null) 'ids': (ids as List<String>),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$restorePhotos<TRes>
    implements CopyWith$Variables$Mutation$restorePhotos<TRes> {
  _CopyWithStubImpl$Variables$Mutation$restorePhotos(this._res);

  TRes _res;

  call({List<String>? ids}) => _res;
}

class Mutation$restorePhotos {
  Mutation$restorePhotos({
    required this.restorePhotos,
    this.$__typename = 'Mutation',
  });

  factory Mutation$restorePhotos.fromJson(Map<String, dynamic> json) {
    final l$restorePhotos = json['restorePhotos'];
    final l$$__typename = json['__typename'];
    return Mutation$restorePhotos(
      restorePhotos: (l$restorePhotos as List<dynamic>)
          .map((e) => (e as String))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<String> restorePhotos;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$restorePhotos = restorePhotos;
    _resultData['restorePhotos'] = l$restorePhotos.map((e) => e).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$restorePhotos = restorePhotos;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$restorePhotos.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$restorePhotos || runtimeType != other.runtimeType) {
      return false;
    }
    final l$restorePhotos = restorePhotos;
    final lOther$restorePhotos = other.restorePhotos;
    if (l$restorePhotos.length != lOther$restorePhotos.length) {
      return false;
    }
    for (int i = 0; i < l$restorePhotos.length; i++) {
      final l$restorePhotos$entry = l$restorePhotos[i];
      final lOther$restorePhotos$entry = lOther$restorePhotos[i];
      if (l$restorePhotos$entry != lOther$restorePhotos$entry) {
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

extension UtilityExtension$Mutation$restorePhotos on Mutation$restorePhotos {
  CopyWith$Mutation$restorePhotos<Mutation$restorePhotos> get copyWith =>
      CopyWith$Mutation$restorePhotos(this, (i) => i);
}

abstract class CopyWith$Mutation$restorePhotos<TRes> {
  factory CopyWith$Mutation$restorePhotos(
    Mutation$restorePhotos instance,
    TRes Function(Mutation$restorePhotos) then,
  ) = _CopyWithImpl$Mutation$restorePhotos;

  factory CopyWith$Mutation$restorePhotos.stub(TRes res) =
      _CopyWithStubImpl$Mutation$restorePhotos;

  TRes call({List<String>? restorePhotos, String? $__typename});
}

class _CopyWithImpl$Mutation$restorePhotos<TRes>
    implements CopyWith$Mutation$restorePhotos<TRes> {
  _CopyWithImpl$Mutation$restorePhotos(this._instance, this._then);

  final Mutation$restorePhotos _instance;

  final TRes Function(Mutation$restorePhotos) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? restorePhotos = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$restorePhotos(
      restorePhotos: restorePhotos == _undefined || restorePhotos == null
          ? _instance.restorePhotos
          : (restorePhotos as List<String>),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$restorePhotos<TRes>
    implements CopyWith$Mutation$restorePhotos<TRes> {
  _CopyWithStubImpl$Mutation$restorePhotos(this._res);

  TRes _res;

  call({List<String>? restorePhotos, String? $__typename}) => _res;
}

const documentNodeMutationrestorePhotos = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'restorePhotos'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'ids')),
          type: ListTypeNode(
            type: NamedTypeNode(name: NameNode(value: 'ID'), isNonNull: true),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'restorePhotos'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'ids'),
                value: VariableNode(name: NameNode(value: 'ids')),
              ),
            ],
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
  ],
);

class Variables$Mutation$purgePhotos {
  factory Variables$Mutation$purgePhotos({List<String>? ids}) =>
      Variables$Mutation$purgePhotos._({if (ids != null) r'ids': ids});

  Variables$Mutation$purgePhotos._(this._$data);

  factory Variables$Mutation$purgePhotos.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('ids')) {
      final l$ids = data['ids'];
      result$data['ids'] = (l$ids as List<dynamic>?)
          ?.map((e) => (e as String))
          .toList();
    }
    return Variables$Mutation$purgePhotos._(result$data);
  }

  Map<String, dynamic> _$data;

  List<String>? get ids => (_$data['ids'] as List<String>?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('ids')) {
      final l$ids = ids;
      result$data['ids'] = l$ids?.map((e) => e).toList();
    }
    return result$data;
  }

  CopyWith$Variables$Mutation$purgePhotos<Variables$Mutation$purgePhotos>
  get copyWith => CopyWith$Variables$Mutation$purgePhotos(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$purgePhotos ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$ids = ids;
    final lOther$ids = other.ids;
    if (_$data.containsKey('ids') != other._$data.containsKey('ids')) {
      return false;
    }
    if (l$ids != null && lOther$ids != null) {
      if (l$ids.length != lOther$ids.length) {
        return false;
      }
      for (int i = 0; i < l$ids.length; i++) {
        final l$ids$entry = l$ids[i];
        final lOther$ids$entry = lOther$ids[i];
        if (l$ids$entry != lOther$ids$entry) {
          return false;
        }
      }
    } else if (l$ids != lOther$ids) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$ids = ids;
    return Object.hashAll([
      _$data.containsKey('ids')
          ? l$ids == null
                ? null
                : Object.hashAll(l$ids.map((v) => v))
          : const {},
    ]);
  }
}

abstract class CopyWith$Variables$Mutation$purgePhotos<TRes> {
  factory CopyWith$Variables$Mutation$purgePhotos(
    Variables$Mutation$purgePhotos instance,
    TRes Function(Variables$Mutation$purgePhotos) then,
  ) = _CopyWithImpl$Variables$Mutation$purgePhotos;

  factory CopyWith$Variables$Mutation$purgePhotos.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$purgePhotos;

  TRes call({List<String>? ids});
}

class _CopyWithImpl$Variables$Mutation$purgePhotos<TRes>
    implements CopyWith$Variables$Mutation$purgePhotos<TRes> {
  _CopyWithImpl$Variables$Mutation$purgePhotos(this._instance, this._then);

  final Variables$Mutation$purgePhotos _instance;

  final TRes Function(Variables$Mutation$purgePhotos) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? ids = _undefined}) => _then(
    Variables$Mutation$purgePhotos._({
      ..._instance._$data,
      if (ids != _undefined) 'ids': (ids as List<String>?),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$purgePhotos<TRes>
    implements CopyWith$Variables$Mutation$purgePhotos<TRes> {
  _CopyWithStubImpl$Variables$Mutation$purgePhotos(this._res);

  TRes _res;

  call({List<String>? ids}) => _res;
}

class Mutation$purgePhotos {
  Mutation$purgePhotos({
    required this.purgePhotos,
    this.$__typename = 'Mutation',
  });

  factory Mutation$purgePhotos.fromJson(Map<String, dynamic> json) {
    final l$purgePhotos = json['purgePhotos'];
    final l$$__typename = json['__typename'];
    return Mutation$purgePhotos(
      purgePhotos: (l$purgePhotos as int),
      $__typename: (l$$__typename as String),
    );
  }

  final int purgePhotos;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$purgePhotos = purgePhotos;
    _resultData['purgePhotos'] = l$purgePhotos;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$purgePhotos = purgePhotos;
    final l$$__typename = $__typename;
    return Object.hashAll([l$purgePhotos, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$purgePhotos || runtimeType != other.runtimeType) {
      return false;
    }
    final l$purgePhotos = purgePhotos;
    final lOther$purgePhotos = other.purgePhotos;
    if (l$purgePhotos != lOther$purgePhotos) {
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

extension UtilityExtension$Mutation$purgePhotos on Mutation$purgePhotos {
  CopyWith$Mutation$purgePhotos<Mutation$purgePhotos> get copyWith =>
      CopyWith$Mutation$purgePhotos(this, (i) => i);
}

abstract class CopyWith$Mutation$purgePhotos<TRes> {
  factory CopyWith$Mutation$purgePhotos(
    Mutation$purgePhotos instance,
    TRes Function(Mutation$purgePhotos) then,
  ) = _CopyWithImpl$Mutation$purgePhotos;

  factory CopyWith$Mutation$purgePhotos.stub(TRes res) =
      _CopyWithStubImpl$Mutation$purgePhotos;

  TRes call({int? purgePhotos, String? $__typename});
}

class _CopyWithImpl$Mutation$purgePhotos<TRes>
    implements CopyWith$Mutation$purgePhotos<TRes> {
  _CopyWithImpl$Mutation$purgePhotos(this._instance, this._then);

  final Mutation$purgePhotos _instance;

  final TRes Function(Mutation$purgePhotos) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? purgePhotos = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$purgePhotos(
      purgePhotos: purgePhotos == _undefined || purgePhotos == null
          ? _instance.purgePhotos
          : (purgePhotos as int),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$purgePhotos<TRes>
    implements CopyWith$Mutation$purgePhotos<TRes> {
  _CopyWithStubImpl$Mutation$purgePhotos(this._res);

  TRes _res;

  call({int? purgePhotos, String? $__typename}) => _res;
}

const documentNodeMutationpurgePhotos = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'purgePhotos'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'ids')),
          type: ListTypeNode(
            type: NamedTypeNode(name: NameNode(value: 'ID'), isNonNull: true),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'purgePhotos'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'ids'),
                value: VariableNode(name: NameNode(value: 'ids')),
              ),
            ],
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
  ],
);

class Variables$Mutation$createPhotoAlbum {
  factory Variables$Mutation$createPhotoAlbum({required String name}) =>
      Variables$Mutation$createPhotoAlbum._({r'name': name});

  Variables$Mutation$createPhotoAlbum._(this._$data);

  factory Variables$Mutation$createPhotoAlbum.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$name = data['name'];
    result$data['name'] = (l$name as String);
    return Variables$Mutation$createPhotoAlbum._(result$data);
  }

  Map<String, dynamic> _$data;

  String get name => (_$data['name'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$name = name;
    result$data['name'] = l$name;
    return result$data;
  }

  CopyWith$Variables$Mutation$createPhotoAlbum<
    Variables$Mutation$createPhotoAlbum
  >
  get copyWith => CopyWith$Variables$Mutation$createPhotoAlbum(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$createPhotoAlbum ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$name = name;
    return Object.hashAll([l$name]);
  }
}

abstract class CopyWith$Variables$Mutation$createPhotoAlbum<TRes> {
  factory CopyWith$Variables$Mutation$createPhotoAlbum(
    Variables$Mutation$createPhotoAlbum instance,
    TRes Function(Variables$Mutation$createPhotoAlbum) then,
  ) = _CopyWithImpl$Variables$Mutation$createPhotoAlbum;

  factory CopyWith$Variables$Mutation$createPhotoAlbum.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$createPhotoAlbum;

  TRes call({String? name});
}

class _CopyWithImpl$Variables$Mutation$createPhotoAlbum<TRes>
    implements CopyWith$Variables$Mutation$createPhotoAlbum<TRes> {
  _CopyWithImpl$Variables$Mutation$createPhotoAlbum(this._instance, this._then);

  final Variables$Mutation$createPhotoAlbum _instance;

  final TRes Function(Variables$Mutation$createPhotoAlbum) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? name = _undefined}) => _then(
    Variables$Mutation$createPhotoAlbum._({
      ..._instance._$data,
      if (name != _undefined && name != null) 'name': (name as String),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$createPhotoAlbum<TRes>
    implements CopyWith$Variables$Mutation$createPhotoAlbum<TRes> {
  _CopyWithStubImpl$Variables$Mutation$createPhotoAlbum(this._res);

  TRes _res;

  call({String? name}) => _res;
}

class Mutation$createPhotoAlbum {
  Mutation$createPhotoAlbum({
    required this.createPhotoAlbum,
    this.$__typename = 'Mutation',
  });

  factory Mutation$createPhotoAlbum.fromJson(Map<String, dynamic> json) {
    final l$createPhotoAlbum = json['createPhotoAlbum'];
    final l$$__typename = json['__typename'];
    return Mutation$createPhotoAlbum(
      createPhotoAlbum: Fragment$fragmentPhotoAlbum.fromJson(
        (l$createPhotoAlbum as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Fragment$fragmentPhotoAlbum createPhotoAlbum;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$createPhotoAlbum = createPhotoAlbum;
    _resultData['createPhotoAlbum'] = l$createPhotoAlbum.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$createPhotoAlbum = createPhotoAlbum;
    final l$$__typename = $__typename;
    return Object.hashAll([l$createPhotoAlbum, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$createPhotoAlbum ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$createPhotoAlbum = createPhotoAlbum;
    final lOther$createPhotoAlbum = other.createPhotoAlbum;
    if (l$createPhotoAlbum != lOther$createPhotoAlbum) {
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

extension UtilityExtension$Mutation$createPhotoAlbum
    on Mutation$createPhotoAlbum {
  CopyWith$Mutation$createPhotoAlbum<Mutation$createPhotoAlbum> get copyWith =>
      CopyWith$Mutation$createPhotoAlbum(this, (i) => i);
}

abstract class CopyWith$Mutation$createPhotoAlbum<TRes> {
  factory CopyWith$Mutation$createPhotoAlbum(
    Mutation$createPhotoAlbum instance,
    TRes Function(Mutation$createPhotoAlbum) then,
  ) = _CopyWithImpl$Mutation$createPhotoAlbum;

  factory CopyWith$Mutation$createPhotoAlbum.stub(TRes res) =
      _CopyWithStubImpl$Mutation$createPhotoAlbum;

  TRes call({
    Fragment$fragmentPhotoAlbum? createPhotoAlbum,
    String? $__typename,
  });
  CopyWith$Fragment$fragmentPhotoAlbum<TRes> get createPhotoAlbum;
}

class _CopyWithImpl$Mutation$createPhotoAlbum<TRes>
    implements CopyWith$Mutation$createPhotoAlbum<TRes> {
  _CopyWithImpl$Mutation$createPhotoAlbum(this._instance, this._then);

  final Mutation$createPhotoAlbum _instance;

  final TRes Function(Mutation$createPhotoAlbum) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? createPhotoAlbum = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$createPhotoAlbum(
      createPhotoAlbum:
          createPhotoAlbum == _undefined || createPhotoAlbum == null
          ? _instance.createPhotoAlbum
          : (createPhotoAlbum as Fragment$fragmentPhotoAlbum),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Fragment$fragmentPhotoAlbum<TRes> get createPhotoAlbum {
    final local$createPhotoAlbum = _instance.createPhotoAlbum;
    return CopyWith$Fragment$fragmentPhotoAlbum(
      local$createPhotoAlbum,
      (e) => call(createPhotoAlbum: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$createPhotoAlbum<TRes>
    implements CopyWith$Mutation$createPhotoAlbum<TRes> {
  _CopyWithStubImpl$Mutation$createPhotoAlbum(this._res);

  TRes _res;

  call({Fragment$fragmentPhotoAlbum? createPhotoAlbum, String? $__typename}) =>
      _res;

  CopyWith$Fragment$fragmentPhotoAlbum<TRes> get createPhotoAlbum =>
      CopyWith$Fragment$fragmentPhotoAlbum.stub(_res);
}

const documentNodeMutationcreatePhotoAlbum = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'createPhotoAlbum'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'name')),
          type: NamedTypeNode(name: NameNode(value: 'String'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'createPhotoAlbum'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'name'),
                value: VariableNode(name: NameNode(value: 'name')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FragmentSpreadNode(
                  name: NameNode(value: 'fragmentPhotoAlbum'),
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
            name: NameNode(value: '__typename'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
        ],
      ),
    ),
    fragmentDefinitionfragmentPhotoAlbum,
    fragmentDefinitionfragmentPhoto,
  ],
);

class Variables$Mutation$renamePhotoAlbum {
  factory Variables$Mutation$renamePhotoAlbum({
    required String id,
    required String name,
  }) => Variables$Mutation$renamePhotoAlbum._({r'id': id, r'name': name});

  Variables$Mutation$renamePhotoAlbum._(this._$data);

  factory Variables$Mutation$renamePhotoAlbum.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$id = data['id'];
    result$data['id'] = (l$id as String);
    final l$name = data['name'];
    result$data['name'] = (l$name as String);
    return Variables$Mutation$renamePhotoAlbum._(result$data);
  }

  Map<String, dynamic> _$data;

  String get id => (_$data['id'] as String);

  String get name => (_$data['name'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$id = id;
    result$data['id'] = l$id;
    final l$name = name;
    result$data['name'] = l$name;
    return result$data;
  }

  CopyWith$Variables$Mutation$renamePhotoAlbum<
    Variables$Mutation$renamePhotoAlbum
  >
  get copyWith => CopyWith$Variables$Mutation$renamePhotoAlbum(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$renamePhotoAlbum ||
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
    return true;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$name = name;
    return Object.hashAll([l$id, l$name]);
  }
}

abstract class CopyWith$Variables$Mutation$renamePhotoAlbum<TRes> {
  factory CopyWith$Variables$Mutation$renamePhotoAlbum(
    Variables$Mutation$renamePhotoAlbum instance,
    TRes Function(Variables$Mutation$renamePhotoAlbum) then,
  ) = _CopyWithImpl$Variables$Mutation$renamePhotoAlbum;

  factory CopyWith$Variables$Mutation$renamePhotoAlbum.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$renamePhotoAlbum;

  TRes call({String? id, String? name});
}

class _CopyWithImpl$Variables$Mutation$renamePhotoAlbum<TRes>
    implements CopyWith$Variables$Mutation$renamePhotoAlbum<TRes> {
  _CopyWithImpl$Variables$Mutation$renamePhotoAlbum(this._instance, this._then);

  final Variables$Mutation$renamePhotoAlbum _instance;

  final TRes Function(Variables$Mutation$renamePhotoAlbum) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? id = _undefined, Object? name = _undefined}) => _then(
    Variables$Mutation$renamePhotoAlbum._({
      ..._instance._$data,
      if (id != _undefined && id != null) 'id': (id as String),
      if (name != _undefined && name != null) 'name': (name as String),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$renamePhotoAlbum<TRes>
    implements CopyWith$Variables$Mutation$renamePhotoAlbum<TRes> {
  _CopyWithStubImpl$Variables$Mutation$renamePhotoAlbum(this._res);

  TRes _res;

  call({String? id, String? name}) => _res;
}

class Mutation$renamePhotoAlbum {
  Mutation$renamePhotoAlbum({
    this.renamePhotoAlbum,
    this.$__typename = 'Mutation',
  });

  factory Mutation$renamePhotoAlbum.fromJson(Map<String, dynamic> json) {
    final l$renamePhotoAlbum = json['renamePhotoAlbum'];
    final l$$__typename = json['__typename'];
    return Mutation$renamePhotoAlbum(
      renamePhotoAlbum: l$renamePhotoAlbum == null
          ? null
          : Fragment$fragmentPhotoAlbum.fromJson(
              (l$renamePhotoAlbum as Map<String, dynamic>),
            ),
      $__typename: (l$$__typename as String),
    );
  }

  final Fragment$fragmentPhotoAlbum? renamePhotoAlbum;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$renamePhotoAlbum = renamePhotoAlbum;
    _resultData['renamePhotoAlbum'] = l$renamePhotoAlbum?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$renamePhotoAlbum = renamePhotoAlbum;
    final l$$__typename = $__typename;
    return Object.hashAll([l$renamePhotoAlbum, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$renamePhotoAlbum ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$renamePhotoAlbum = renamePhotoAlbum;
    final lOther$renamePhotoAlbum = other.renamePhotoAlbum;
    if (l$renamePhotoAlbum != lOther$renamePhotoAlbum) {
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

extension UtilityExtension$Mutation$renamePhotoAlbum
    on Mutation$renamePhotoAlbum {
  CopyWith$Mutation$renamePhotoAlbum<Mutation$renamePhotoAlbum> get copyWith =>
      CopyWith$Mutation$renamePhotoAlbum(this, (i) => i);
}

abstract class CopyWith$Mutation$renamePhotoAlbum<TRes> {
  factory CopyWith$Mutation$renamePhotoAlbum(
    Mutation$renamePhotoAlbum instance,
    TRes Function(Mutation$renamePhotoAlbum) then,
  ) = _CopyWithImpl$Mutation$renamePhotoAlbum;

  factory CopyWith$Mutation$renamePhotoAlbum.stub(TRes res) =
      _CopyWithStubImpl$Mutation$renamePhotoAlbum;

  TRes call({
    Fragment$fragmentPhotoAlbum? renamePhotoAlbum,
    String? $__typename,
  });
  CopyWith$Fragment$fragmentPhotoAlbum<TRes> get renamePhotoAlbum;
}

class _CopyWithImpl$Mutation$renamePhotoAlbum<TRes>
    implements CopyWith$Mutation$renamePhotoAlbum<TRes> {
  _CopyWithImpl$Mutation$renamePhotoAlbum(this._instance, this._then);

  final Mutation$renamePhotoAlbum _instance;

  final TRes Function(Mutation$renamePhotoAlbum) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? renamePhotoAlbum = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$renamePhotoAlbum(
      renamePhotoAlbum: renamePhotoAlbum == _undefined
          ? _instance.renamePhotoAlbum
          : (renamePhotoAlbum as Fragment$fragmentPhotoAlbum?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Fragment$fragmentPhotoAlbum<TRes> get renamePhotoAlbum {
    final local$renamePhotoAlbum = _instance.renamePhotoAlbum;
    return local$renamePhotoAlbum == null
        ? CopyWith$Fragment$fragmentPhotoAlbum.stub(_then(_instance))
        : CopyWith$Fragment$fragmentPhotoAlbum(
            local$renamePhotoAlbum,
            (e) => call(renamePhotoAlbum: e),
          );
  }
}

class _CopyWithStubImpl$Mutation$renamePhotoAlbum<TRes>
    implements CopyWith$Mutation$renamePhotoAlbum<TRes> {
  _CopyWithStubImpl$Mutation$renamePhotoAlbum(this._res);

  TRes _res;

  call({Fragment$fragmentPhotoAlbum? renamePhotoAlbum, String? $__typename}) =>
      _res;

  CopyWith$Fragment$fragmentPhotoAlbum<TRes> get renamePhotoAlbum =>
      CopyWith$Fragment$fragmentPhotoAlbum.stub(_res);
}

const documentNodeMutationrenamePhotoAlbum = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'renamePhotoAlbum'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'id')),
          type: NamedTypeNode(name: NameNode(value: 'ID'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'name')),
          type: NamedTypeNode(name: NameNode(value: 'String'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'renamePhotoAlbum'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'id'),
                value: VariableNode(name: NameNode(value: 'id')),
              ),
              ArgumentNode(
                name: NameNode(value: 'name'),
                value: VariableNode(name: NameNode(value: 'name')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FragmentSpreadNode(
                  name: NameNode(value: 'fragmentPhotoAlbum'),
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
            name: NameNode(value: '__typename'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
        ],
      ),
    ),
    fragmentDefinitionfragmentPhotoAlbum,
    fragmentDefinitionfragmentPhoto,
  ],
);

class Variables$Mutation$deletePhotoAlbum {
  factory Variables$Mutation$deletePhotoAlbum({required String id}) =>
      Variables$Mutation$deletePhotoAlbum._({r'id': id});

  Variables$Mutation$deletePhotoAlbum._(this._$data);

  factory Variables$Mutation$deletePhotoAlbum.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$id = data['id'];
    result$data['id'] = (l$id as String);
    return Variables$Mutation$deletePhotoAlbum._(result$data);
  }

  Map<String, dynamic> _$data;

  String get id => (_$data['id'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$id = id;
    result$data['id'] = l$id;
    return result$data;
  }

  CopyWith$Variables$Mutation$deletePhotoAlbum<
    Variables$Mutation$deletePhotoAlbum
  >
  get copyWith => CopyWith$Variables$Mutation$deletePhotoAlbum(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$deletePhotoAlbum ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$id = id;
    return Object.hashAll([l$id]);
  }
}

abstract class CopyWith$Variables$Mutation$deletePhotoAlbum<TRes> {
  factory CopyWith$Variables$Mutation$deletePhotoAlbum(
    Variables$Mutation$deletePhotoAlbum instance,
    TRes Function(Variables$Mutation$deletePhotoAlbum) then,
  ) = _CopyWithImpl$Variables$Mutation$deletePhotoAlbum;

  factory CopyWith$Variables$Mutation$deletePhotoAlbum.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$deletePhotoAlbum;

  TRes call({String? id});
}

class _CopyWithImpl$Variables$Mutation$deletePhotoAlbum<TRes>
    implements CopyWith$Variables$Mutation$deletePhotoAlbum<TRes> {
  _CopyWithImpl$Variables$Mutation$deletePhotoAlbum(this._instance, this._then);

  final Variables$Mutation$deletePhotoAlbum _instance;

  final TRes Function(Variables$Mutation$deletePhotoAlbum) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? id = _undefined}) => _then(
    Variables$Mutation$deletePhotoAlbum._({
      ..._instance._$data,
      if (id != _undefined && id != null) 'id': (id as String),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$deletePhotoAlbum<TRes>
    implements CopyWith$Variables$Mutation$deletePhotoAlbum<TRes> {
  _CopyWithStubImpl$Variables$Mutation$deletePhotoAlbum(this._res);

  TRes _res;

  call({String? id}) => _res;
}

class Mutation$deletePhotoAlbum {
  Mutation$deletePhotoAlbum({
    required this.deletePhotoAlbum,
    this.$__typename = 'Mutation',
  });

  factory Mutation$deletePhotoAlbum.fromJson(Map<String, dynamic> json) {
    final l$deletePhotoAlbum = json['deletePhotoAlbum'];
    final l$$__typename = json['__typename'];
    return Mutation$deletePhotoAlbum(
      deletePhotoAlbum: (l$deletePhotoAlbum as bool),
      $__typename: (l$$__typename as String),
    );
  }

  final bool deletePhotoAlbum;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$deletePhotoAlbum = deletePhotoAlbum;
    _resultData['deletePhotoAlbum'] = l$deletePhotoAlbum;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$deletePhotoAlbum = deletePhotoAlbum;
    final l$$__typename = $__typename;
    return Object.hashAll([l$deletePhotoAlbum, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$deletePhotoAlbum ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$deletePhotoAlbum = deletePhotoAlbum;
    final lOther$deletePhotoAlbum = other.deletePhotoAlbum;
    if (l$deletePhotoAlbum != lOther$deletePhotoAlbum) {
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

extension UtilityExtension$Mutation$deletePhotoAlbum
    on Mutation$deletePhotoAlbum {
  CopyWith$Mutation$deletePhotoAlbum<Mutation$deletePhotoAlbum> get copyWith =>
      CopyWith$Mutation$deletePhotoAlbum(this, (i) => i);
}

abstract class CopyWith$Mutation$deletePhotoAlbum<TRes> {
  factory CopyWith$Mutation$deletePhotoAlbum(
    Mutation$deletePhotoAlbum instance,
    TRes Function(Mutation$deletePhotoAlbum) then,
  ) = _CopyWithImpl$Mutation$deletePhotoAlbum;

  factory CopyWith$Mutation$deletePhotoAlbum.stub(TRes res) =
      _CopyWithStubImpl$Mutation$deletePhotoAlbum;

  TRes call({bool? deletePhotoAlbum, String? $__typename});
}

class _CopyWithImpl$Mutation$deletePhotoAlbum<TRes>
    implements CopyWith$Mutation$deletePhotoAlbum<TRes> {
  _CopyWithImpl$Mutation$deletePhotoAlbum(this._instance, this._then);

  final Mutation$deletePhotoAlbum _instance;

  final TRes Function(Mutation$deletePhotoAlbum) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? deletePhotoAlbum = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$deletePhotoAlbum(
      deletePhotoAlbum:
          deletePhotoAlbum == _undefined || deletePhotoAlbum == null
          ? _instance.deletePhotoAlbum
          : (deletePhotoAlbum as bool),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$deletePhotoAlbum<TRes>
    implements CopyWith$Mutation$deletePhotoAlbum<TRes> {
  _CopyWithStubImpl$Mutation$deletePhotoAlbum(this._res);

  TRes _res;

  call({bool? deletePhotoAlbum, String? $__typename}) => _res;
}

const documentNodeMutationdeletePhotoAlbum = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'deletePhotoAlbum'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'id')),
          type: NamedTypeNode(name: NameNode(value: 'ID'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'deletePhotoAlbum'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'id'),
                value: VariableNode(name: NameNode(value: 'id')),
              ),
            ],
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
  ],
);

class Variables$Mutation$setPhotoAlbumCover {
  factory Variables$Mutation$setPhotoAlbumCover({
    required String id,
    String? photoId,
  }) => Variables$Mutation$setPhotoAlbumCover._({
    r'id': id,
    if (photoId != null) r'photoId': photoId,
  });

  Variables$Mutation$setPhotoAlbumCover._(this._$data);

  factory Variables$Mutation$setPhotoAlbumCover.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$id = data['id'];
    result$data['id'] = (l$id as String);
    if (data.containsKey('photoId')) {
      final l$photoId = data['photoId'];
      result$data['photoId'] = (l$photoId as String?);
    }
    return Variables$Mutation$setPhotoAlbumCover._(result$data);
  }

  Map<String, dynamic> _$data;

  String get id => (_$data['id'] as String);

  String? get photoId => (_$data['photoId'] as String?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$id = id;
    result$data['id'] = l$id;
    if (_$data.containsKey('photoId')) {
      final l$photoId = photoId;
      result$data['photoId'] = l$photoId;
    }
    return result$data;
  }

  CopyWith$Variables$Mutation$setPhotoAlbumCover<
    Variables$Mutation$setPhotoAlbumCover
  >
  get copyWith =>
      CopyWith$Variables$Mutation$setPhotoAlbumCover(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$setPhotoAlbumCover ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$photoId = photoId;
    final lOther$photoId = other.photoId;
    if (_$data.containsKey('photoId') != other._$data.containsKey('photoId')) {
      return false;
    }
    if (l$photoId != lOther$photoId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$photoId = photoId;
    return Object.hashAll([
      l$id,
      _$data.containsKey('photoId') ? l$photoId : const {},
    ]);
  }
}

abstract class CopyWith$Variables$Mutation$setPhotoAlbumCover<TRes> {
  factory CopyWith$Variables$Mutation$setPhotoAlbumCover(
    Variables$Mutation$setPhotoAlbumCover instance,
    TRes Function(Variables$Mutation$setPhotoAlbumCover) then,
  ) = _CopyWithImpl$Variables$Mutation$setPhotoAlbumCover;

  factory CopyWith$Variables$Mutation$setPhotoAlbumCover.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$setPhotoAlbumCover;

  TRes call({String? id, String? photoId});
}

class _CopyWithImpl$Variables$Mutation$setPhotoAlbumCover<TRes>
    implements CopyWith$Variables$Mutation$setPhotoAlbumCover<TRes> {
  _CopyWithImpl$Variables$Mutation$setPhotoAlbumCover(
    this._instance,
    this._then,
  );

  final Variables$Mutation$setPhotoAlbumCover _instance;

  final TRes Function(Variables$Mutation$setPhotoAlbumCover) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? id = _undefined, Object? photoId = _undefined}) => _then(
    Variables$Mutation$setPhotoAlbumCover._({
      ..._instance._$data,
      if (id != _undefined && id != null) 'id': (id as String),
      if (photoId != _undefined) 'photoId': (photoId as String?),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$setPhotoAlbumCover<TRes>
    implements CopyWith$Variables$Mutation$setPhotoAlbumCover<TRes> {
  _CopyWithStubImpl$Variables$Mutation$setPhotoAlbumCover(this._res);

  TRes _res;

  call({String? id, String? photoId}) => _res;
}

class Mutation$setPhotoAlbumCover {
  Mutation$setPhotoAlbumCover({
    this.setPhotoAlbumCover,
    this.$__typename = 'Mutation',
  });

  factory Mutation$setPhotoAlbumCover.fromJson(Map<String, dynamic> json) {
    final l$setPhotoAlbumCover = json['setPhotoAlbumCover'];
    final l$$__typename = json['__typename'];
    return Mutation$setPhotoAlbumCover(
      setPhotoAlbumCover: l$setPhotoAlbumCover == null
          ? null
          : Fragment$fragmentPhotoAlbum.fromJson(
              (l$setPhotoAlbumCover as Map<String, dynamic>),
            ),
      $__typename: (l$$__typename as String),
    );
  }

  final Fragment$fragmentPhotoAlbum? setPhotoAlbumCover;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$setPhotoAlbumCover = setPhotoAlbumCover;
    _resultData['setPhotoAlbumCover'] = l$setPhotoAlbumCover?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$setPhotoAlbumCover = setPhotoAlbumCover;
    final l$$__typename = $__typename;
    return Object.hashAll([l$setPhotoAlbumCover, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$setPhotoAlbumCover ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$setPhotoAlbumCover = setPhotoAlbumCover;
    final lOther$setPhotoAlbumCover = other.setPhotoAlbumCover;
    if (l$setPhotoAlbumCover != lOther$setPhotoAlbumCover) {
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

extension UtilityExtension$Mutation$setPhotoAlbumCover
    on Mutation$setPhotoAlbumCover {
  CopyWith$Mutation$setPhotoAlbumCover<Mutation$setPhotoAlbumCover>
  get copyWith => CopyWith$Mutation$setPhotoAlbumCover(this, (i) => i);
}

abstract class CopyWith$Mutation$setPhotoAlbumCover<TRes> {
  factory CopyWith$Mutation$setPhotoAlbumCover(
    Mutation$setPhotoAlbumCover instance,
    TRes Function(Mutation$setPhotoAlbumCover) then,
  ) = _CopyWithImpl$Mutation$setPhotoAlbumCover;

  factory CopyWith$Mutation$setPhotoAlbumCover.stub(TRes res) =
      _CopyWithStubImpl$Mutation$setPhotoAlbumCover;

  TRes call({
    Fragment$fragmentPhotoAlbum? setPhotoAlbumCover,
    String? $__typename,
  });
  CopyWith$Fragment$fragmentPhotoAlbum<TRes> get setPhotoAlbumCover;
}

class _CopyWithImpl$Mutation$setPhotoAlbumCover<TRes>
    implements CopyWith$Mutation$setPhotoAlbumCover<TRes> {
  _CopyWithImpl$Mutation$setPhotoAlbumCover(this._instance, this._then);

  final Mutation$setPhotoAlbumCover _instance;

  final TRes Function(Mutation$setPhotoAlbumCover) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? setPhotoAlbumCover = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$setPhotoAlbumCover(
      setPhotoAlbumCover: setPhotoAlbumCover == _undefined
          ? _instance.setPhotoAlbumCover
          : (setPhotoAlbumCover as Fragment$fragmentPhotoAlbum?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Fragment$fragmentPhotoAlbum<TRes> get setPhotoAlbumCover {
    final local$setPhotoAlbumCover = _instance.setPhotoAlbumCover;
    return local$setPhotoAlbumCover == null
        ? CopyWith$Fragment$fragmentPhotoAlbum.stub(_then(_instance))
        : CopyWith$Fragment$fragmentPhotoAlbum(
            local$setPhotoAlbumCover,
            (e) => call(setPhotoAlbumCover: e),
          );
  }
}

class _CopyWithStubImpl$Mutation$setPhotoAlbumCover<TRes>
    implements CopyWith$Mutation$setPhotoAlbumCover<TRes> {
  _CopyWithStubImpl$Mutation$setPhotoAlbumCover(this._res);

  TRes _res;

  call({
    Fragment$fragmentPhotoAlbum? setPhotoAlbumCover,
    String? $__typename,
  }) => _res;

  CopyWith$Fragment$fragmentPhotoAlbum<TRes> get setPhotoAlbumCover =>
      CopyWith$Fragment$fragmentPhotoAlbum.stub(_res);
}

const documentNodeMutationsetPhotoAlbumCover = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'setPhotoAlbumCover'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'id')),
          type: NamedTypeNode(name: NameNode(value: 'ID'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'photoId')),
          type: NamedTypeNode(name: NameNode(value: 'ID'), isNonNull: false),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'setPhotoAlbumCover'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'id'),
                value: VariableNode(name: NameNode(value: 'id')),
              ),
              ArgumentNode(
                name: NameNode(value: 'photoId'),
                value: VariableNode(name: NameNode(value: 'photoId')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FragmentSpreadNode(
                  name: NameNode(value: 'fragmentPhotoAlbum'),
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
            name: NameNode(value: '__typename'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
        ],
      ),
    ),
    fragmentDefinitionfragmentPhotoAlbum,
    fragmentDefinitionfragmentPhoto,
  ],
);

class Variables$Mutation$addPhotosToAlbum {
  factory Variables$Mutation$addPhotosToAlbum({
    required String albumId,
    required List<String> photoIds,
  }) => Variables$Mutation$addPhotosToAlbum._({
    r'albumId': albumId,
    r'photoIds': photoIds,
  });

  Variables$Mutation$addPhotosToAlbum._(this._$data);

  factory Variables$Mutation$addPhotosToAlbum.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$albumId = data['albumId'];
    result$data['albumId'] = (l$albumId as String);
    final l$photoIds = data['photoIds'];
    result$data['photoIds'] = (l$photoIds as List<dynamic>)
        .map((e) => (e as String))
        .toList();
    return Variables$Mutation$addPhotosToAlbum._(result$data);
  }

  Map<String, dynamic> _$data;

  String get albumId => (_$data['albumId'] as String);

  List<String> get photoIds => (_$data['photoIds'] as List<String>);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$albumId = albumId;
    result$data['albumId'] = l$albumId;
    final l$photoIds = photoIds;
    result$data['photoIds'] = l$photoIds.map((e) => e).toList();
    return result$data;
  }

  CopyWith$Variables$Mutation$addPhotosToAlbum<
    Variables$Mutation$addPhotosToAlbum
  >
  get copyWith => CopyWith$Variables$Mutation$addPhotosToAlbum(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$addPhotosToAlbum ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$albumId = albumId;
    final lOther$albumId = other.albumId;
    if (l$albumId != lOther$albumId) {
      return false;
    }
    final l$photoIds = photoIds;
    final lOther$photoIds = other.photoIds;
    if (l$photoIds.length != lOther$photoIds.length) {
      return false;
    }
    for (int i = 0; i < l$photoIds.length; i++) {
      final l$photoIds$entry = l$photoIds[i];
      final lOther$photoIds$entry = lOther$photoIds[i];
      if (l$photoIds$entry != lOther$photoIds$entry) {
        return false;
      }
    }
    return true;
  }

  @override
  int get hashCode {
    final l$albumId = albumId;
    final l$photoIds = photoIds;
    return Object.hashAll([
      l$albumId,
      Object.hashAll(l$photoIds.map((v) => v)),
    ]);
  }
}

abstract class CopyWith$Variables$Mutation$addPhotosToAlbum<TRes> {
  factory CopyWith$Variables$Mutation$addPhotosToAlbum(
    Variables$Mutation$addPhotosToAlbum instance,
    TRes Function(Variables$Mutation$addPhotosToAlbum) then,
  ) = _CopyWithImpl$Variables$Mutation$addPhotosToAlbum;

  factory CopyWith$Variables$Mutation$addPhotosToAlbum.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$addPhotosToAlbum;

  TRes call({String? albumId, List<String>? photoIds});
}

class _CopyWithImpl$Variables$Mutation$addPhotosToAlbum<TRes>
    implements CopyWith$Variables$Mutation$addPhotosToAlbum<TRes> {
  _CopyWithImpl$Variables$Mutation$addPhotosToAlbum(this._instance, this._then);

  final Variables$Mutation$addPhotosToAlbum _instance;

  final TRes Function(Variables$Mutation$addPhotosToAlbum) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? albumId = _undefined, Object? photoIds = _undefined}) =>
      _then(
        Variables$Mutation$addPhotosToAlbum._({
          ..._instance._$data,
          if (albumId != _undefined && albumId != null)
            'albumId': (albumId as String),
          if (photoIds != _undefined && photoIds != null)
            'photoIds': (photoIds as List<String>),
        }),
      );
}

class _CopyWithStubImpl$Variables$Mutation$addPhotosToAlbum<TRes>
    implements CopyWith$Variables$Mutation$addPhotosToAlbum<TRes> {
  _CopyWithStubImpl$Variables$Mutation$addPhotosToAlbum(this._res);

  TRes _res;

  call({String? albumId, List<String>? photoIds}) => _res;
}

class Mutation$addPhotosToAlbum {
  Mutation$addPhotosToAlbum({
    required this.addPhotosToAlbum,
    this.$__typename = 'Mutation',
  });

  factory Mutation$addPhotosToAlbum.fromJson(Map<String, dynamic> json) {
    final l$addPhotosToAlbum = json['addPhotosToAlbum'];
    final l$$__typename = json['__typename'];
    return Mutation$addPhotosToAlbum(
      addPhotosToAlbum: (l$addPhotosToAlbum as int),
      $__typename: (l$$__typename as String),
    );
  }

  final int addPhotosToAlbum;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$addPhotosToAlbum = addPhotosToAlbum;
    _resultData['addPhotosToAlbum'] = l$addPhotosToAlbum;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$addPhotosToAlbum = addPhotosToAlbum;
    final l$$__typename = $__typename;
    return Object.hashAll([l$addPhotosToAlbum, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$addPhotosToAlbum ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$addPhotosToAlbum = addPhotosToAlbum;
    final lOther$addPhotosToAlbum = other.addPhotosToAlbum;
    if (l$addPhotosToAlbum != lOther$addPhotosToAlbum) {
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

extension UtilityExtension$Mutation$addPhotosToAlbum
    on Mutation$addPhotosToAlbum {
  CopyWith$Mutation$addPhotosToAlbum<Mutation$addPhotosToAlbum> get copyWith =>
      CopyWith$Mutation$addPhotosToAlbum(this, (i) => i);
}

abstract class CopyWith$Mutation$addPhotosToAlbum<TRes> {
  factory CopyWith$Mutation$addPhotosToAlbum(
    Mutation$addPhotosToAlbum instance,
    TRes Function(Mutation$addPhotosToAlbum) then,
  ) = _CopyWithImpl$Mutation$addPhotosToAlbum;

  factory CopyWith$Mutation$addPhotosToAlbum.stub(TRes res) =
      _CopyWithStubImpl$Mutation$addPhotosToAlbum;

  TRes call({int? addPhotosToAlbum, String? $__typename});
}

class _CopyWithImpl$Mutation$addPhotosToAlbum<TRes>
    implements CopyWith$Mutation$addPhotosToAlbum<TRes> {
  _CopyWithImpl$Mutation$addPhotosToAlbum(this._instance, this._then);

  final Mutation$addPhotosToAlbum _instance;

  final TRes Function(Mutation$addPhotosToAlbum) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? addPhotosToAlbum = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$addPhotosToAlbum(
      addPhotosToAlbum:
          addPhotosToAlbum == _undefined || addPhotosToAlbum == null
          ? _instance.addPhotosToAlbum
          : (addPhotosToAlbum as int),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$addPhotosToAlbum<TRes>
    implements CopyWith$Mutation$addPhotosToAlbum<TRes> {
  _CopyWithStubImpl$Mutation$addPhotosToAlbum(this._res);

  TRes _res;

  call({int? addPhotosToAlbum, String? $__typename}) => _res;
}

const documentNodeMutationaddPhotosToAlbum = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'addPhotosToAlbum'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'albumId')),
          type: NamedTypeNode(name: NameNode(value: 'ID'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'photoIds')),
          type: ListTypeNode(
            type: NamedTypeNode(name: NameNode(value: 'ID'), isNonNull: true),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'addPhotosToAlbum'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'albumId'),
                value: VariableNode(name: NameNode(value: 'albumId')),
              ),
              ArgumentNode(
                name: NameNode(value: 'photoIds'),
                value: VariableNode(name: NameNode(value: 'photoIds')),
              ),
            ],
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
  ],
);

class Variables$Mutation$removePhotosFromAlbum {
  factory Variables$Mutation$removePhotosFromAlbum({
    required String albumId,
    required List<String> photoIds,
  }) => Variables$Mutation$removePhotosFromAlbum._({
    r'albumId': albumId,
    r'photoIds': photoIds,
  });

  Variables$Mutation$removePhotosFromAlbum._(this._$data);

  factory Variables$Mutation$removePhotosFromAlbum.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$albumId = data['albumId'];
    result$data['albumId'] = (l$albumId as String);
    final l$photoIds = data['photoIds'];
    result$data['photoIds'] = (l$photoIds as List<dynamic>)
        .map((e) => (e as String))
        .toList();
    return Variables$Mutation$removePhotosFromAlbum._(result$data);
  }

  Map<String, dynamic> _$data;

  String get albumId => (_$data['albumId'] as String);

  List<String> get photoIds => (_$data['photoIds'] as List<String>);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$albumId = albumId;
    result$data['albumId'] = l$albumId;
    final l$photoIds = photoIds;
    result$data['photoIds'] = l$photoIds.map((e) => e).toList();
    return result$data;
  }

  CopyWith$Variables$Mutation$removePhotosFromAlbum<
    Variables$Mutation$removePhotosFromAlbum
  >
  get copyWith =>
      CopyWith$Variables$Mutation$removePhotosFromAlbum(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$removePhotosFromAlbum ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$albumId = albumId;
    final lOther$albumId = other.albumId;
    if (l$albumId != lOther$albumId) {
      return false;
    }
    final l$photoIds = photoIds;
    final lOther$photoIds = other.photoIds;
    if (l$photoIds.length != lOther$photoIds.length) {
      return false;
    }
    for (int i = 0; i < l$photoIds.length; i++) {
      final l$photoIds$entry = l$photoIds[i];
      final lOther$photoIds$entry = lOther$photoIds[i];
      if (l$photoIds$entry != lOther$photoIds$entry) {
        return false;
      }
    }
    return true;
  }

  @override
  int get hashCode {
    final l$albumId = albumId;
    final l$photoIds = photoIds;
    return Object.hashAll([
      l$albumId,
      Object.hashAll(l$photoIds.map((v) => v)),
    ]);
  }
}

abstract class CopyWith$Variables$Mutation$removePhotosFromAlbum<TRes> {
  factory CopyWith$Variables$Mutation$removePhotosFromAlbum(
    Variables$Mutation$removePhotosFromAlbum instance,
    TRes Function(Variables$Mutation$removePhotosFromAlbum) then,
  ) = _CopyWithImpl$Variables$Mutation$removePhotosFromAlbum;

  factory CopyWith$Variables$Mutation$removePhotosFromAlbum.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$removePhotosFromAlbum;

  TRes call({String? albumId, List<String>? photoIds});
}

class _CopyWithImpl$Variables$Mutation$removePhotosFromAlbum<TRes>
    implements CopyWith$Variables$Mutation$removePhotosFromAlbum<TRes> {
  _CopyWithImpl$Variables$Mutation$removePhotosFromAlbum(
    this._instance,
    this._then,
  );

  final Variables$Mutation$removePhotosFromAlbum _instance;

  final TRes Function(Variables$Mutation$removePhotosFromAlbum) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? albumId = _undefined, Object? photoIds = _undefined}) =>
      _then(
        Variables$Mutation$removePhotosFromAlbum._({
          ..._instance._$data,
          if (albumId != _undefined && albumId != null)
            'albumId': (albumId as String),
          if (photoIds != _undefined && photoIds != null)
            'photoIds': (photoIds as List<String>),
        }),
      );
}

class _CopyWithStubImpl$Variables$Mutation$removePhotosFromAlbum<TRes>
    implements CopyWith$Variables$Mutation$removePhotosFromAlbum<TRes> {
  _CopyWithStubImpl$Variables$Mutation$removePhotosFromAlbum(this._res);

  TRes _res;

  call({String? albumId, List<String>? photoIds}) => _res;
}

class Mutation$removePhotosFromAlbum {
  Mutation$removePhotosFromAlbum({
    required this.removePhotosFromAlbum,
    this.$__typename = 'Mutation',
  });

  factory Mutation$removePhotosFromAlbum.fromJson(Map<String, dynamic> json) {
    final l$removePhotosFromAlbum = json['removePhotosFromAlbum'];
    final l$$__typename = json['__typename'];
    return Mutation$removePhotosFromAlbum(
      removePhotosFromAlbum: (l$removePhotosFromAlbum as int),
      $__typename: (l$$__typename as String),
    );
  }

  final int removePhotosFromAlbum;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$removePhotosFromAlbum = removePhotosFromAlbum;
    _resultData['removePhotosFromAlbum'] = l$removePhotosFromAlbum;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$removePhotosFromAlbum = removePhotosFromAlbum;
    final l$$__typename = $__typename;
    return Object.hashAll([l$removePhotosFromAlbum, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$removePhotosFromAlbum ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$removePhotosFromAlbum = removePhotosFromAlbum;
    final lOther$removePhotosFromAlbum = other.removePhotosFromAlbum;
    if (l$removePhotosFromAlbum != lOther$removePhotosFromAlbum) {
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

extension UtilityExtension$Mutation$removePhotosFromAlbum
    on Mutation$removePhotosFromAlbum {
  CopyWith$Mutation$removePhotosFromAlbum<Mutation$removePhotosFromAlbum>
  get copyWith => CopyWith$Mutation$removePhotosFromAlbum(this, (i) => i);
}

abstract class CopyWith$Mutation$removePhotosFromAlbum<TRes> {
  factory CopyWith$Mutation$removePhotosFromAlbum(
    Mutation$removePhotosFromAlbum instance,
    TRes Function(Mutation$removePhotosFromAlbum) then,
  ) = _CopyWithImpl$Mutation$removePhotosFromAlbum;

  factory CopyWith$Mutation$removePhotosFromAlbum.stub(TRes res) =
      _CopyWithStubImpl$Mutation$removePhotosFromAlbum;

  TRes call({int? removePhotosFromAlbum, String? $__typename});
}

class _CopyWithImpl$Mutation$removePhotosFromAlbum<TRes>
    implements CopyWith$Mutation$removePhotosFromAlbum<TRes> {
  _CopyWithImpl$Mutation$removePhotosFromAlbum(this._instance, this._then);

  final Mutation$removePhotosFromAlbum _instance;

  final TRes Function(Mutation$removePhotosFromAlbum) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? removePhotosFromAlbum = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$removePhotosFromAlbum(
      removePhotosFromAlbum:
          removePhotosFromAlbum == _undefined || removePhotosFromAlbum == null
          ? _instance.removePhotosFromAlbum
          : (removePhotosFromAlbum as int),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$removePhotosFromAlbum<TRes>
    implements CopyWith$Mutation$removePhotosFromAlbum<TRes> {
  _CopyWithStubImpl$Mutation$removePhotosFromAlbum(this._res);

  TRes _res;

  call({int? removePhotosFromAlbum, String? $__typename}) => _res;
}

const documentNodeMutationremovePhotosFromAlbum = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'removePhotosFromAlbum'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'albumId')),
          type: NamedTypeNode(name: NameNode(value: 'ID'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'photoIds')),
          type: ListTypeNode(
            type: NamedTypeNode(name: NameNode(value: 'ID'), isNonNull: true),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'removePhotosFromAlbum'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'albumId'),
                value: VariableNode(name: NameNode(value: 'albumId')),
              ),
              ArgumentNode(
                name: NameNode(value: 'photoIds'),
                value: VariableNode(name: NameNode(value: 'photoIds')),
              ),
            ],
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
  ],
);

class Variables$Mutation$setPhotoAlbumMember {
  factory Variables$Mutation$setPhotoAlbumMember({
    required String albumId,
    required String userId,
    Enum$PhotoAlbumRole? role,
  }) => Variables$Mutation$setPhotoAlbumMember._({
    r'albumId': albumId,
    r'userId': userId,
    if (role != null) r'role': role,
  });

  Variables$Mutation$setPhotoAlbumMember._(this._$data);

  factory Variables$Mutation$setPhotoAlbumMember.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$albumId = data['albumId'];
    result$data['albumId'] = (l$albumId as String);
    final l$userId = data['userId'];
    result$data['userId'] = (l$userId as String);
    if (data.containsKey('role')) {
      final l$role = data['role'];
      result$data['role'] = l$role == null
          ? null
          : fromJson$Enum$PhotoAlbumRole((l$role as String));
    }
    return Variables$Mutation$setPhotoAlbumMember._(result$data);
  }

  Map<String, dynamic> _$data;

  String get albumId => (_$data['albumId'] as String);

  String get userId => (_$data['userId'] as String);

  Enum$PhotoAlbumRole? get role => (_$data['role'] as Enum$PhotoAlbumRole?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$albumId = albumId;
    result$data['albumId'] = l$albumId;
    final l$userId = userId;
    result$data['userId'] = l$userId;
    if (_$data.containsKey('role')) {
      final l$role = role;
      result$data['role'] = l$role == null
          ? null
          : toJson$Enum$PhotoAlbumRole(l$role);
    }
    return result$data;
  }

  CopyWith$Variables$Mutation$setPhotoAlbumMember<
    Variables$Mutation$setPhotoAlbumMember
  >
  get copyWith =>
      CopyWith$Variables$Mutation$setPhotoAlbumMember(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$setPhotoAlbumMember ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$albumId = albumId;
    final lOther$albumId = other.albumId;
    if (l$albumId != lOther$albumId) {
      return false;
    }
    final l$userId = userId;
    final lOther$userId = other.userId;
    if (l$userId != lOther$userId) {
      return false;
    }
    final l$role = role;
    final lOther$role = other.role;
    if (_$data.containsKey('role') != other._$data.containsKey('role')) {
      return false;
    }
    if (l$role != lOther$role) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$albumId = albumId;
    final l$userId = userId;
    final l$role = role;
    return Object.hashAll([
      l$albumId,
      l$userId,
      _$data.containsKey('role') ? l$role : const {},
    ]);
  }
}

abstract class CopyWith$Variables$Mutation$setPhotoAlbumMember<TRes> {
  factory CopyWith$Variables$Mutation$setPhotoAlbumMember(
    Variables$Mutation$setPhotoAlbumMember instance,
    TRes Function(Variables$Mutation$setPhotoAlbumMember) then,
  ) = _CopyWithImpl$Variables$Mutation$setPhotoAlbumMember;

  factory CopyWith$Variables$Mutation$setPhotoAlbumMember.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$setPhotoAlbumMember;

  TRes call({String? albumId, String? userId, Enum$PhotoAlbumRole? role});
}

class _CopyWithImpl$Variables$Mutation$setPhotoAlbumMember<TRes>
    implements CopyWith$Variables$Mutation$setPhotoAlbumMember<TRes> {
  _CopyWithImpl$Variables$Mutation$setPhotoAlbumMember(
    this._instance,
    this._then,
  );

  final Variables$Mutation$setPhotoAlbumMember _instance;

  final TRes Function(Variables$Mutation$setPhotoAlbumMember) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? albumId = _undefined,
    Object? userId = _undefined,
    Object? role = _undefined,
  }) => _then(
    Variables$Mutation$setPhotoAlbumMember._({
      ..._instance._$data,
      if (albumId != _undefined && albumId != null)
        'albumId': (albumId as String),
      if (userId != _undefined && userId != null) 'userId': (userId as String),
      if (role != _undefined) 'role': (role as Enum$PhotoAlbumRole?),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$setPhotoAlbumMember<TRes>
    implements CopyWith$Variables$Mutation$setPhotoAlbumMember<TRes> {
  _CopyWithStubImpl$Variables$Mutation$setPhotoAlbumMember(this._res);

  TRes _res;

  call({String? albumId, String? userId, Enum$PhotoAlbumRole? role}) => _res;
}

class Mutation$setPhotoAlbumMember {
  Mutation$setPhotoAlbumMember({
    required this.setPhotoAlbumMember,
    this.$__typename = 'Mutation',
  });

  factory Mutation$setPhotoAlbumMember.fromJson(Map<String, dynamic> json) {
    final l$setPhotoAlbumMember = json['setPhotoAlbumMember'];
    final l$$__typename = json['__typename'];
    return Mutation$setPhotoAlbumMember(
      setPhotoAlbumMember: (l$setPhotoAlbumMember as bool),
      $__typename: (l$$__typename as String),
    );
  }

  final bool setPhotoAlbumMember;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$setPhotoAlbumMember = setPhotoAlbumMember;
    _resultData['setPhotoAlbumMember'] = l$setPhotoAlbumMember;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$setPhotoAlbumMember = setPhotoAlbumMember;
    final l$$__typename = $__typename;
    return Object.hashAll([l$setPhotoAlbumMember, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$setPhotoAlbumMember ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$setPhotoAlbumMember = setPhotoAlbumMember;
    final lOther$setPhotoAlbumMember = other.setPhotoAlbumMember;
    if (l$setPhotoAlbumMember != lOther$setPhotoAlbumMember) {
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

extension UtilityExtension$Mutation$setPhotoAlbumMember
    on Mutation$setPhotoAlbumMember {
  CopyWith$Mutation$setPhotoAlbumMember<Mutation$setPhotoAlbumMember>
  get copyWith => CopyWith$Mutation$setPhotoAlbumMember(this, (i) => i);
}

abstract class CopyWith$Mutation$setPhotoAlbumMember<TRes> {
  factory CopyWith$Mutation$setPhotoAlbumMember(
    Mutation$setPhotoAlbumMember instance,
    TRes Function(Mutation$setPhotoAlbumMember) then,
  ) = _CopyWithImpl$Mutation$setPhotoAlbumMember;

  factory CopyWith$Mutation$setPhotoAlbumMember.stub(TRes res) =
      _CopyWithStubImpl$Mutation$setPhotoAlbumMember;

  TRes call({bool? setPhotoAlbumMember, String? $__typename});
}

class _CopyWithImpl$Mutation$setPhotoAlbumMember<TRes>
    implements CopyWith$Mutation$setPhotoAlbumMember<TRes> {
  _CopyWithImpl$Mutation$setPhotoAlbumMember(this._instance, this._then);

  final Mutation$setPhotoAlbumMember _instance;

  final TRes Function(Mutation$setPhotoAlbumMember) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? setPhotoAlbumMember = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$setPhotoAlbumMember(
      setPhotoAlbumMember:
          setPhotoAlbumMember == _undefined || setPhotoAlbumMember == null
          ? _instance.setPhotoAlbumMember
          : (setPhotoAlbumMember as bool),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$setPhotoAlbumMember<TRes>
    implements CopyWith$Mutation$setPhotoAlbumMember<TRes> {
  _CopyWithStubImpl$Mutation$setPhotoAlbumMember(this._res);

  TRes _res;

  call({bool? setPhotoAlbumMember, String? $__typename}) => _res;
}

const documentNodeMutationsetPhotoAlbumMember = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'setPhotoAlbumMember'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'albumId')),
          type: NamedTypeNode(name: NameNode(value: 'ID'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'userId')),
          type: NamedTypeNode(name: NameNode(value: 'ID'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'role')),
          type: NamedTypeNode(
            name: NameNode(value: 'PhotoAlbumRole'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'setPhotoAlbumMember'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'albumId'),
                value: VariableNode(name: NameNode(value: 'albumId')),
              ),
              ArgumentNode(
                name: NameNode(value: 'userId'),
                value: VariableNode(name: NameNode(value: 'userId')),
              ),
              ArgumentNode(
                name: NameNode(value: 'role'),
                value: VariableNode(name: NameNode(value: 'role')),
              ),
            ],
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
  ],
);

class Variables$Mutation$leavePhotoAlbum {
  factory Variables$Mutation$leavePhotoAlbum({required String albumId}) =>
      Variables$Mutation$leavePhotoAlbum._({r'albumId': albumId});

  Variables$Mutation$leavePhotoAlbum._(this._$data);

  factory Variables$Mutation$leavePhotoAlbum.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$albumId = data['albumId'];
    result$data['albumId'] = (l$albumId as String);
    return Variables$Mutation$leavePhotoAlbum._(result$data);
  }

  Map<String, dynamic> _$data;

  String get albumId => (_$data['albumId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$albumId = albumId;
    result$data['albumId'] = l$albumId;
    return result$data;
  }

  CopyWith$Variables$Mutation$leavePhotoAlbum<
    Variables$Mutation$leavePhotoAlbum
  >
  get copyWith => CopyWith$Variables$Mutation$leavePhotoAlbum(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$leavePhotoAlbum ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$albumId = albumId;
    final lOther$albumId = other.albumId;
    if (l$albumId != lOther$albumId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$albumId = albumId;
    return Object.hashAll([l$albumId]);
  }
}

abstract class CopyWith$Variables$Mutation$leavePhotoAlbum<TRes> {
  factory CopyWith$Variables$Mutation$leavePhotoAlbum(
    Variables$Mutation$leavePhotoAlbum instance,
    TRes Function(Variables$Mutation$leavePhotoAlbum) then,
  ) = _CopyWithImpl$Variables$Mutation$leavePhotoAlbum;

  factory CopyWith$Variables$Mutation$leavePhotoAlbum.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$leavePhotoAlbum;

  TRes call({String? albumId});
}

class _CopyWithImpl$Variables$Mutation$leavePhotoAlbum<TRes>
    implements CopyWith$Variables$Mutation$leavePhotoAlbum<TRes> {
  _CopyWithImpl$Variables$Mutation$leavePhotoAlbum(this._instance, this._then);

  final Variables$Mutation$leavePhotoAlbum _instance;

  final TRes Function(Variables$Mutation$leavePhotoAlbum) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? albumId = _undefined}) => _then(
    Variables$Mutation$leavePhotoAlbum._({
      ..._instance._$data,
      if (albumId != _undefined && albumId != null)
        'albumId': (albumId as String),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$leavePhotoAlbum<TRes>
    implements CopyWith$Variables$Mutation$leavePhotoAlbum<TRes> {
  _CopyWithStubImpl$Variables$Mutation$leavePhotoAlbum(this._res);

  TRes _res;

  call({String? albumId}) => _res;
}

class Mutation$leavePhotoAlbum {
  Mutation$leavePhotoAlbum({
    required this.leavePhotoAlbum,
    this.$__typename = 'Mutation',
  });

  factory Mutation$leavePhotoAlbum.fromJson(Map<String, dynamic> json) {
    final l$leavePhotoAlbum = json['leavePhotoAlbum'];
    final l$$__typename = json['__typename'];
    return Mutation$leavePhotoAlbum(
      leavePhotoAlbum: (l$leavePhotoAlbum as bool),
      $__typename: (l$$__typename as String),
    );
  }

  final bool leavePhotoAlbum;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$leavePhotoAlbum = leavePhotoAlbum;
    _resultData['leavePhotoAlbum'] = l$leavePhotoAlbum;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$leavePhotoAlbum = leavePhotoAlbum;
    final l$$__typename = $__typename;
    return Object.hashAll([l$leavePhotoAlbum, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$leavePhotoAlbum ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$leavePhotoAlbum = leavePhotoAlbum;
    final lOther$leavePhotoAlbum = other.leavePhotoAlbum;
    if (l$leavePhotoAlbum != lOther$leavePhotoAlbum) {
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

extension UtilityExtension$Mutation$leavePhotoAlbum
    on Mutation$leavePhotoAlbum {
  CopyWith$Mutation$leavePhotoAlbum<Mutation$leavePhotoAlbum> get copyWith =>
      CopyWith$Mutation$leavePhotoAlbum(this, (i) => i);
}

abstract class CopyWith$Mutation$leavePhotoAlbum<TRes> {
  factory CopyWith$Mutation$leavePhotoAlbum(
    Mutation$leavePhotoAlbum instance,
    TRes Function(Mutation$leavePhotoAlbum) then,
  ) = _CopyWithImpl$Mutation$leavePhotoAlbum;

  factory CopyWith$Mutation$leavePhotoAlbum.stub(TRes res) =
      _CopyWithStubImpl$Mutation$leavePhotoAlbum;

  TRes call({bool? leavePhotoAlbum, String? $__typename});
}

class _CopyWithImpl$Mutation$leavePhotoAlbum<TRes>
    implements CopyWith$Mutation$leavePhotoAlbum<TRes> {
  _CopyWithImpl$Mutation$leavePhotoAlbum(this._instance, this._then);

  final Mutation$leavePhotoAlbum _instance;

  final TRes Function(Mutation$leavePhotoAlbum) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? leavePhotoAlbum = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$leavePhotoAlbum(
      leavePhotoAlbum: leavePhotoAlbum == _undefined || leavePhotoAlbum == null
          ? _instance.leavePhotoAlbum
          : (leavePhotoAlbum as bool),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$leavePhotoAlbum<TRes>
    implements CopyWith$Mutation$leavePhotoAlbum<TRes> {
  _CopyWithStubImpl$Mutation$leavePhotoAlbum(this._res);

  TRes _res;

  call({bool? leavePhotoAlbum, String? $__typename}) => _res;
}

const documentNodeMutationleavePhotoAlbum = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'leavePhotoAlbum'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'albumId')),
          type: NamedTypeNode(name: NameNode(value: 'ID'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'leavePhotoAlbum'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'albumId'),
                value: VariableNode(name: NameNode(value: 'albumId')),
              ),
            ],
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
  ],
);

class Variables$Mutation$setPhotoRootOwner {
  factory Variables$Mutation$setPhotoRootOwner({
    required String rootId,
    String? userId,
    bool? visibleToAll,
  }) => Variables$Mutation$setPhotoRootOwner._({
    r'rootId': rootId,
    if (userId != null) r'userId': userId,
    if (visibleToAll != null) r'visibleToAll': visibleToAll,
  });

  Variables$Mutation$setPhotoRootOwner._(this._$data);

  factory Variables$Mutation$setPhotoRootOwner.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$rootId = data['rootId'];
    result$data['rootId'] = (l$rootId as String);
    if (data.containsKey('userId')) {
      final l$userId = data['userId'];
      result$data['userId'] = (l$userId as String?);
    }
    if (data.containsKey('visibleToAll')) {
      final l$visibleToAll = data['visibleToAll'];
      result$data['visibleToAll'] = (l$visibleToAll as bool?);
    }
    return Variables$Mutation$setPhotoRootOwner._(result$data);
  }

  Map<String, dynamic> _$data;

  String get rootId => (_$data['rootId'] as String);

  String? get userId => (_$data['userId'] as String?);

  bool? get visibleToAll => (_$data['visibleToAll'] as bool?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$rootId = rootId;
    result$data['rootId'] = l$rootId;
    if (_$data.containsKey('userId')) {
      final l$userId = userId;
      result$data['userId'] = l$userId;
    }
    if (_$data.containsKey('visibleToAll')) {
      final l$visibleToAll = visibleToAll;
      result$data['visibleToAll'] = l$visibleToAll;
    }
    return result$data;
  }

  CopyWith$Variables$Mutation$setPhotoRootOwner<
    Variables$Mutation$setPhotoRootOwner
  >
  get copyWith => CopyWith$Variables$Mutation$setPhotoRootOwner(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$setPhotoRootOwner ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$rootId = rootId;
    final lOther$rootId = other.rootId;
    if (l$rootId != lOther$rootId) {
      return false;
    }
    final l$userId = userId;
    final lOther$userId = other.userId;
    if (_$data.containsKey('userId') != other._$data.containsKey('userId')) {
      return false;
    }
    if (l$userId != lOther$userId) {
      return false;
    }
    final l$visibleToAll = visibleToAll;
    final lOther$visibleToAll = other.visibleToAll;
    if (_$data.containsKey('visibleToAll') !=
        other._$data.containsKey('visibleToAll')) {
      return false;
    }
    if (l$visibleToAll != lOther$visibleToAll) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$rootId = rootId;
    final l$userId = userId;
    final l$visibleToAll = visibleToAll;
    return Object.hashAll([
      l$rootId,
      _$data.containsKey('userId') ? l$userId : const {},
      _$data.containsKey('visibleToAll') ? l$visibleToAll : const {},
    ]);
  }
}

abstract class CopyWith$Variables$Mutation$setPhotoRootOwner<TRes> {
  factory CopyWith$Variables$Mutation$setPhotoRootOwner(
    Variables$Mutation$setPhotoRootOwner instance,
    TRes Function(Variables$Mutation$setPhotoRootOwner) then,
  ) = _CopyWithImpl$Variables$Mutation$setPhotoRootOwner;

  factory CopyWith$Variables$Mutation$setPhotoRootOwner.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$setPhotoRootOwner;

  TRes call({String? rootId, String? userId, bool? visibleToAll});
}

class _CopyWithImpl$Variables$Mutation$setPhotoRootOwner<TRes>
    implements CopyWith$Variables$Mutation$setPhotoRootOwner<TRes> {
  _CopyWithImpl$Variables$Mutation$setPhotoRootOwner(
    this._instance,
    this._then,
  );

  final Variables$Mutation$setPhotoRootOwner _instance;

  final TRes Function(Variables$Mutation$setPhotoRootOwner) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? rootId = _undefined,
    Object? userId = _undefined,
    Object? visibleToAll = _undefined,
  }) => _then(
    Variables$Mutation$setPhotoRootOwner._({
      ..._instance._$data,
      if (rootId != _undefined && rootId != null) 'rootId': (rootId as String),
      if (userId != _undefined) 'userId': (userId as String?),
      if (visibleToAll != _undefined) 'visibleToAll': (visibleToAll as bool?),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$setPhotoRootOwner<TRes>
    implements CopyWith$Variables$Mutation$setPhotoRootOwner<TRes> {
  _CopyWithStubImpl$Variables$Mutation$setPhotoRootOwner(this._res);

  TRes _res;

  call({String? rootId, String? userId, bool? visibleToAll}) => _res;
}

class Mutation$setPhotoRootOwner {
  Mutation$setPhotoRootOwner({
    required this.setPhotoRootOwner,
    this.$__typename = 'Mutation',
  });

  factory Mutation$setPhotoRootOwner.fromJson(Map<String, dynamic> json) {
    final l$setPhotoRootOwner = json['setPhotoRootOwner'];
    final l$$__typename = json['__typename'];
    return Mutation$setPhotoRootOwner(
      setPhotoRootOwner: Mutation$setPhotoRootOwner$setPhotoRootOwner.fromJson(
        (l$setPhotoRootOwner as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$setPhotoRootOwner$setPhotoRootOwner setPhotoRootOwner;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$setPhotoRootOwner = setPhotoRootOwner;
    _resultData['setPhotoRootOwner'] = l$setPhotoRootOwner.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$setPhotoRootOwner = setPhotoRootOwner;
    final l$$__typename = $__typename;
    return Object.hashAll([l$setPhotoRootOwner, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$setPhotoRootOwner ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$setPhotoRootOwner = setPhotoRootOwner;
    final lOther$setPhotoRootOwner = other.setPhotoRootOwner;
    if (l$setPhotoRootOwner != lOther$setPhotoRootOwner) {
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

extension UtilityExtension$Mutation$setPhotoRootOwner
    on Mutation$setPhotoRootOwner {
  CopyWith$Mutation$setPhotoRootOwner<Mutation$setPhotoRootOwner>
  get copyWith => CopyWith$Mutation$setPhotoRootOwner(this, (i) => i);
}

abstract class CopyWith$Mutation$setPhotoRootOwner<TRes> {
  factory CopyWith$Mutation$setPhotoRootOwner(
    Mutation$setPhotoRootOwner instance,
    TRes Function(Mutation$setPhotoRootOwner) then,
  ) = _CopyWithImpl$Mutation$setPhotoRootOwner;

  factory CopyWith$Mutation$setPhotoRootOwner.stub(TRes res) =
      _CopyWithStubImpl$Mutation$setPhotoRootOwner;

  TRes call({
    Mutation$setPhotoRootOwner$setPhotoRootOwner? setPhotoRootOwner,
    String? $__typename,
  });
  CopyWith$Mutation$setPhotoRootOwner$setPhotoRootOwner<TRes>
  get setPhotoRootOwner;
}

class _CopyWithImpl$Mutation$setPhotoRootOwner<TRes>
    implements CopyWith$Mutation$setPhotoRootOwner<TRes> {
  _CopyWithImpl$Mutation$setPhotoRootOwner(this._instance, this._then);

  final Mutation$setPhotoRootOwner _instance;

  final TRes Function(Mutation$setPhotoRootOwner) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? setPhotoRootOwner = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$setPhotoRootOwner(
      setPhotoRootOwner:
          setPhotoRootOwner == _undefined || setPhotoRootOwner == null
          ? _instance.setPhotoRootOwner
          : (setPhotoRootOwner as Mutation$setPhotoRootOwner$setPhotoRootOwner),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$setPhotoRootOwner$setPhotoRootOwner<TRes>
  get setPhotoRootOwner {
    final local$setPhotoRootOwner = _instance.setPhotoRootOwner;
    return CopyWith$Mutation$setPhotoRootOwner$setPhotoRootOwner(
      local$setPhotoRootOwner,
      (e) => call(setPhotoRootOwner: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$setPhotoRootOwner<TRes>
    implements CopyWith$Mutation$setPhotoRootOwner<TRes> {
  _CopyWithStubImpl$Mutation$setPhotoRootOwner(this._res);

  TRes _res;

  call({
    Mutation$setPhotoRootOwner$setPhotoRootOwner? setPhotoRootOwner,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$setPhotoRootOwner$setPhotoRootOwner<TRes>
  get setPhotoRootOwner =>
      CopyWith$Mutation$setPhotoRootOwner$setPhotoRootOwner.stub(_res);
}

const documentNodeMutationsetPhotoRootOwner = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'setPhotoRootOwner'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'rootId')),
          type: NamedTypeNode(name: NameNode(value: 'ID'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'userId')),
          type: NamedTypeNode(name: NameNode(value: 'ID'), isNonNull: false),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'visibleToAll')),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'setPhotoRootOwner'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'rootId'),
                value: VariableNode(name: NameNode(value: 'rootId')),
              ),
              ArgumentNode(
                name: NameNode(value: 'userId'),
                value: VariableNode(name: NameNode(value: 'userId')),
              ),
              ArgumentNode(
                name: NameNode(value: 'visibleToAll'),
                value: VariableNode(name: NameNode(value: 'visibleToAll')),
              ),
            ],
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
                  name: NameNode(value: 'visibleToAll'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'albumName'),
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
                  name: NameNode(value: 'directory'),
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
    ),
  ],
);

class Mutation$setPhotoRootOwner$setPhotoRootOwner {
  Mutation$setPhotoRootOwner$setPhotoRootOwner({
    required this.id,
    required this.name,
    required this.visibleToAll,
    this.albumName,
    required this.photoCount,
    this.owner,
    required this.directory,
    this.$__typename = 'PhotoRoot',
  });

  factory Mutation$setPhotoRootOwner$setPhotoRootOwner.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$name = json['name'];
    final l$visibleToAll = json['visibleToAll'];
    final l$albumName = json['albumName'];
    final l$photoCount = json['photoCount'];
    final l$owner = json['owner'];
    final l$directory = json['directory'];
    final l$$__typename = json['__typename'];
    return Mutation$setPhotoRootOwner$setPhotoRootOwner(
      id: (l$id as String),
      name: (l$name as String),
      visibleToAll: (l$visibleToAll as bool),
      albumName: (l$albumName as String?),
      photoCount: (l$photoCount as int),
      owner: l$owner == null
          ? null
          : Mutation$setPhotoRootOwner$setPhotoRootOwner$owner.fromJson(
              (l$owner as Map<String, dynamic>),
            ),
      directory:
          Mutation$setPhotoRootOwner$setPhotoRootOwner$directory.fromJson(
            (l$directory as Map<String, dynamic>),
          ),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String name;

  final bool visibleToAll;

  final String? albumName;

  final int photoCount;

  final Mutation$setPhotoRootOwner$setPhotoRootOwner$owner? owner;

  final Mutation$setPhotoRootOwner$setPhotoRootOwner$directory directory;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$name = name;
    _resultData['name'] = l$name;
    final l$visibleToAll = visibleToAll;
    _resultData['visibleToAll'] = l$visibleToAll;
    final l$albumName = albumName;
    _resultData['albumName'] = l$albumName;
    final l$photoCount = photoCount;
    _resultData['photoCount'] = l$photoCount;
    final l$owner = owner;
    _resultData['owner'] = l$owner?.toJson();
    final l$directory = directory;
    _resultData['directory'] = l$directory.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$name = name;
    final l$visibleToAll = visibleToAll;
    final l$albumName = albumName;
    final l$photoCount = photoCount;
    final l$owner = owner;
    final l$directory = directory;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$name,
      l$visibleToAll,
      l$albumName,
      l$photoCount,
      l$owner,
      l$directory,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$setPhotoRootOwner$setPhotoRootOwner ||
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
    final l$visibleToAll = visibleToAll;
    final lOther$visibleToAll = other.visibleToAll;
    if (l$visibleToAll != lOther$visibleToAll) {
      return false;
    }
    final l$albumName = albumName;
    final lOther$albumName = other.albumName;
    if (l$albumName != lOther$albumName) {
      return false;
    }
    final l$photoCount = photoCount;
    final lOther$photoCount = other.photoCount;
    if (l$photoCount != lOther$photoCount) {
      return false;
    }
    final l$owner = owner;
    final lOther$owner = other.owner;
    if (l$owner != lOther$owner) {
      return false;
    }
    final l$directory = directory;
    final lOther$directory = other.directory;
    if (l$directory != lOther$directory) {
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

extension UtilityExtension$Mutation$setPhotoRootOwner$setPhotoRootOwner
    on Mutation$setPhotoRootOwner$setPhotoRootOwner {
  CopyWith$Mutation$setPhotoRootOwner$setPhotoRootOwner<
    Mutation$setPhotoRootOwner$setPhotoRootOwner
  >
  get copyWith =>
      CopyWith$Mutation$setPhotoRootOwner$setPhotoRootOwner(this, (i) => i);
}

abstract class CopyWith$Mutation$setPhotoRootOwner$setPhotoRootOwner<TRes> {
  factory CopyWith$Mutation$setPhotoRootOwner$setPhotoRootOwner(
    Mutation$setPhotoRootOwner$setPhotoRootOwner instance,
    TRes Function(Mutation$setPhotoRootOwner$setPhotoRootOwner) then,
  ) = _CopyWithImpl$Mutation$setPhotoRootOwner$setPhotoRootOwner;

  factory CopyWith$Mutation$setPhotoRootOwner$setPhotoRootOwner.stub(TRes res) =
      _CopyWithStubImpl$Mutation$setPhotoRootOwner$setPhotoRootOwner;

  TRes call({
    String? id,
    String? name,
    bool? visibleToAll,
    String? albumName,
    int? photoCount,
    Mutation$setPhotoRootOwner$setPhotoRootOwner$owner? owner,
    Mutation$setPhotoRootOwner$setPhotoRootOwner$directory? directory,
    String? $__typename,
  });
  CopyWith$Mutation$setPhotoRootOwner$setPhotoRootOwner$owner<TRes> get owner;
  CopyWith$Mutation$setPhotoRootOwner$setPhotoRootOwner$directory<TRes>
  get directory;
}

class _CopyWithImpl$Mutation$setPhotoRootOwner$setPhotoRootOwner<TRes>
    implements CopyWith$Mutation$setPhotoRootOwner$setPhotoRootOwner<TRes> {
  _CopyWithImpl$Mutation$setPhotoRootOwner$setPhotoRootOwner(
    this._instance,
    this._then,
  );

  final Mutation$setPhotoRootOwner$setPhotoRootOwner _instance;

  final TRes Function(Mutation$setPhotoRootOwner$setPhotoRootOwner) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? name = _undefined,
    Object? visibleToAll = _undefined,
    Object? albumName = _undefined,
    Object? photoCount = _undefined,
    Object? owner = _undefined,
    Object? directory = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$setPhotoRootOwner$setPhotoRootOwner(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      name: name == _undefined || name == null
          ? _instance.name
          : (name as String),
      visibleToAll: visibleToAll == _undefined || visibleToAll == null
          ? _instance.visibleToAll
          : (visibleToAll as bool),
      albumName: albumName == _undefined
          ? _instance.albumName
          : (albumName as String?),
      photoCount: photoCount == _undefined || photoCount == null
          ? _instance.photoCount
          : (photoCount as int),
      owner: owner == _undefined
          ? _instance.owner
          : (owner as Mutation$setPhotoRootOwner$setPhotoRootOwner$owner?),
      directory: directory == _undefined || directory == null
          ? _instance.directory
          : (directory
                as Mutation$setPhotoRootOwner$setPhotoRootOwner$directory),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$setPhotoRootOwner$setPhotoRootOwner$owner<TRes> get owner {
    final local$owner = _instance.owner;
    return local$owner == null
        ? CopyWith$Mutation$setPhotoRootOwner$setPhotoRootOwner$owner.stub(
            _then(_instance),
          )
        : CopyWith$Mutation$setPhotoRootOwner$setPhotoRootOwner$owner(
            local$owner,
            (e) => call(owner: e),
          );
  }

  CopyWith$Mutation$setPhotoRootOwner$setPhotoRootOwner$directory<TRes>
  get directory {
    final local$directory = _instance.directory;
    return CopyWith$Mutation$setPhotoRootOwner$setPhotoRootOwner$directory(
      local$directory,
      (e) => call(directory: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$setPhotoRootOwner$setPhotoRootOwner<TRes>
    implements CopyWith$Mutation$setPhotoRootOwner$setPhotoRootOwner<TRes> {
  _CopyWithStubImpl$Mutation$setPhotoRootOwner$setPhotoRootOwner(this._res);

  TRes _res;

  call({
    String? id,
    String? name,
    bool? visibleToAll,
    String? albumName,
    int? photoCount,
    Mutation$setPhotoRootOwner$setPhotoRootOwner$owner? owner,
    Mutation$setPhotoRootOwner$setPhotoRootOwner$directory? directory,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$setPhotoRootOwner$setPhotoRootOwner$owner<TRes> get owner =>
      CopyWith$Mutation$setPhotoRootOwner$setPhotoRootOwner$owner.stub(_res);

  CopyWith$Mutation$setPhotoRootOwner$setPhotoRootOwner$directory<TRes>
  get directory =>
      CopyWith$Mutation$setPhotoRootOwner$setPhotoRootOwner$directory.stub(
        _res,
      );
}

class Mutation$setPhotoRootOwner$setPhotoRootOwner$owner {
  Mutation$setPhotoRootOwner$setPhotoRootOwner$owner({
    required this.id,
    this.name,
    this.$__typename = 'ShareableUser',
  });

  factory Mutation$setPhotoRootOwner$setPhotoRootOwner$owner.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$name = json['name'];
    final l$$__typename = json['__typename'];
    return Mutation$setPhotoRootOwner$setPhotoRootOwner$owner(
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
    if (other is! Mutation$setPhotoRootOwner$setPhotoRootOwner$owner ||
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

extension UtilityExtension$Mutation$setPhotoRootOwner$setPhotoRootOwner$owner
    on Mutation$setPhotoRootOwner$setPhotoRootOwner$owner {
  CopyWith$Mutation$setPhotoRootOwner$setPhotoRootOwner$owner<
    Mutation$setPhotoRootOwner$setPhotoRootOwner$owner
  >
  get copyWith => CopyWith$Mutation$setPhotoRootOwner$setPhotoRootOwner$owner(
    this,
    (i) => i,
  );
}

abstract class CopyWith$Mutation$setPhotoRootOwner$setPhotoRootOwner$owner<
  TRes
> {
  factory CopyWith$Mutation$setPhotoRootOwner$setPhotoRootOwner$owner(
    Mutation$setPhotoRootOwner$setPhotoRootOwner$owner instance,
    TRes Function(Mutation$setPhotoRootOwner$setPhotoRootOwner$owner) then,
  ) = _CopyWithImpl$Mutation$setPhotoRootOwner$setPhotoRootOwner$owner;

  factory CopyWith$Mutation$setPhotoRootOwner$setPhotoRootOwner$owner.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$setPhotoRootOwner$setPhotoRootOwner$owner;

  TRes call({String? id, String? name, String? $__typename});
}

class _CopyWithImpl$Mutation$setPhotoRootOwner$setPhotoRootOwner$owner<TRes>
    implements
        CopyWith$Mutation$setPhotoRootOwner$setPhotoRootOwner$owner<TRes> {
  _CopyWithImpl$Mutation$setPhotoRootOwner$setPhotoRootOwner$owner(
    this._instance,
    this._then,
  );

  final Mutation$setPhotoRootOwner$setPhotoRootOwner$owner _instance;

  final TRes Function(Mutation$setPhotoRootOwner$setPhotoRootOwner$owner) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? name = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$setPhotoRootOwner$setPhotoRootOwner$owner(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      name: name == _undefined ? _instance.name : (name as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$setPhotoRootOwner$setPhotoRootOwner$owner<TRes>
    implements
        CopyWith$Mutation$setPhotoRootOwner$setPhotoRootOwner$owner<TRes> {
  _CopyWithStubImpl$Mutation$setPhotoRootOwner$setPhotoRootOwner$owner(
    this._res,
  );

  TRes _res;

  call({String? id, String? name, String? $__typename}) => _res;
}

class Mutation$setPhotoRootOwner$setPhotoRootOwner$directory {
  Mutation$setPhotoRootOwner$setPhotoRootOwner$directory({
    required this.id,
    required this.name,
    this.$__typename = 'Directory',
  });

  factory Mutation$setPhotoRootOwner$setPhotoRootOwner$directory.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$name = json['name'];
    final l$$__typename = json['__typename'];
    return Mutation$setPhotoRootOwner$setPhotoRootOwner$directory(
      id: (l$id as String),
      name: (l$name as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String name;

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
    if (other is! Mutation$setPhotoRootOwner$setPhotoRootOwner$directory ||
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

extension UtilityExtension$Mutation$setPhotoRootOwner$setPhotoRootOwner$directory
    on Mutation$setPhotoRootOwner$setPhotoRootOwner$directory {
  CopyWith$Mutation$setPhotoRootOwner$setPhotoRootOwner$directory<
    Mutation$setPhotoRootOwner$setPhotoRootOwner$directory
  >
  get copyWith =>
      CopyWith$Mutation$setPhotoRootOwner$setPhotoRootOwner$directory(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$setPhotoRootOwner$setPhotoRootOwner$directory<
  TRes
> {
  factory CopyWith$Mutation$setPhotoRootOwner$setPhotoRootOwner$directory(
    Mutation$setPhotoRootOwner$setPhotoRootOwner$directory instance,
    TRes Function(Mutation$setPhotoRootOwner$setPhotoRootOwner$directory) then,
  ) = _CopyWithImpl$Mutation$setPhotoRootOwner$setPhotoRootOwner$directory;

  factory CopyWith$Mutation$setPhotoRootOwner$setPhotoRootOwner$directory.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$setPhotoRootOwner$setPhotoRootOwner$directory;

  TRes call({String? id, String? name, String? $__typename});
}

class _CopyWithImpl$Mutation$setPhotoRootOwner$setPhotoRootOwner$directory<TRes>
    implements
        CopyWith$Mutation$setPhotoRootOwner$setPhotoRootOwner$directory<TRes> {
  _CopyWithImpl$Mutation$setPhotoRootOwner$setPhotoRootOwner$directory(
    this._instance,
    this._then,
  );

  final Mutation$setPhotoRootOwner$setPhotoRootOwner$directory _instance;

  final TRes Function(Mutation$setPhotoRootOwner$setPhotoRootOwner$directory)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? name = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$setPhotoRootOwner$setPhotoRootOwner$directory(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      name: name == _undefined || name == null
          ? _instance.name
          : (name as String),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$setPhotoRootOwner$setPhotoRootOwner$directory<
  TRes
>
    implements
        CopyWith$Mutation$setPhotoRootOwner$setPhotoRootOwner$directory<TRes> {
  _CopyWithStubImpl$Mutation$setPhotoRootOwner$setPhotoRootOwner$directory(
    this._res,
  );

  TRes _res;

  call({String? id, String? name, String? $__typename}) => _res;
}
