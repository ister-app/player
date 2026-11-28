import 'fragmentPhoto.graphql.dart';
import 'fragmentPhotoAlbum.graphql.dart';
import 'fragmentPhotoDetail.graphql.dart';

import 'package:gql/ast.dart';

import 'schema.graphql.dart';

class Query$photoConfig {
  Query$photoConfig({required this.photoConfig, this.$__typename = 'Query'});

  factory Query$photoConfig.fromJson(Map<String, dynamic> json) {
    final l$photoConfig = json['photoConfig'];
    final l$$__typename = json['__typename'];
    return Query$photoConfig(
      photoConfig: Query$photoConfig$photoConfig.fromJson(
        (l$photoConfig as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$photoConfig$photoConfig photoConfig;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$photoConfig = photoConfig;
    _resultData['photoConfig'] = l$photoConfig.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$photoConfig = photoConfig;
    final l$$__typename = $__typename;
    return Object.hashAll([l$photoConfig, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$photoConfig || runtimeType != other.runtimeType) {
      return false;
    }
    final l$photoConfig = photoConfig;
    final lOther$photoConfig = other.photoConfig;
    if (l$photoConfig != lOther$photoConfig) {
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

extension UtilityExtension$Query$photoConfig on Query$photoConfig {
  CopyWith$Query$photoConfig<Query$photoConfig> get copyWith =>
      CopyWith$Query$photoConfig(this, (i) => i);
}

abstract class CopyWith$Query$photoConfig<TRes> {
  factory CopyWith$Query$photoConfig(
    Query$photoConfig instance,
    TRes Function(Query$photoConfig) then,
  ) = _CopyWithImpl$Query$photoConfig;

  factory CopyWith$Query$photoConfig.stub(TRes res) =
      _CopyWithStubImpl$Query$photoConfig;

  TRes call({Query$photoConfig$photoConfig? photoConfig, String? $__typename});
  CopyWith$Query$photoConfig$photoConfig<TRes> get photoConfig;
}

class _CopyWithImpl$Query$photoConfig<TRes>
    implements CopyWith$Query$photoConfig<TRes> {
  _CopyWithImpl$Query$photoConfig(this._instance, this._then);

  final Query$photoConfig _instance;

  final TRes Function(Query$photoConfig) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? photoConfig = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$photoConfig(
      photoConfig: photoConfig == _undefined || photoConfig == null
          ? _instance.photoConfig
          : (photoConfig as Query$photoConfig$photoConfig),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Query$photoConfig$photoConfig<TRes> get photoConfig {
    final local$photoConfig = _instance.photoConfig;
    return CopyWith$Query$photoConfig$photoConfig(
      local$photoConfig,
      (e) => call(photoConfig: e),
    );
  }
}

class _CopyWithStubImpl$Query$photoConfig<TRes>
    implements CopyWith$Query$photoConfig<TRes> {
  _CopyWithStubImpl$Query$photoConfig(this._res);

  TRes _res;

  call({Query$photoConfig$photoConfig? photoConfig, String? $__typename}) =>
      _res;

  CopyWith$Query$photoConfig$photoConfig<TRes> get photoConfig =>
      CopyWith$Query$photoConfig$photoConfig.stub(_res);
}

const documentNodeQueryphotoConfig = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'photoConfig'),
      variableDefinitions: [],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'photoConfig'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'available'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'uploadNodeUrl'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'mapTileUrl'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'mapAttribution'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'placesEnabled'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'trashRetentionDays'),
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
  ],
);

class Query$photoConfig$photoConfig {
  Query$photoConfig$photoConfig({
    required this.available,
    this.uploadNodeUrl,
    this.mapTileUrl,
    this.mapAttribution,
    required this.placesEnabled,
    required this.trashRetentionDays,
    this.$__typename = 'PhotoConfig',
  });

  factory Query$photoConfig$photoConfig.fromJson(Map<String, dynamic> json) {
    final l$available = json['available'];
    final l$uploadNodeUrl = json['uploadNodeUrl'];
    final l$mapTileUrl = json['mapTileUrl'];
    final l$mapAttribution = json['mapAttribution'];
    final l$placesEnabled = json['placesEnabled'];
    final l$trashRetentionDays = json['trashRetentionDays'];
    final l$$__typename = json['__typename'];
    return Query$photoConfig$photoConfig(
      available: (l$available as bool),
      uploadNodeUrl: (l$uploadNodeUrl as String?),
      mapTileUrl: (l$mapTileUrl as String?),
      mapAttribution: (l$mapAttribution as String?),
      placesEnabled: (l$placesEnabled as bool),
      trashRetentionDays: (l$trashRetentionDays as int),
      $__typename: (l$$__typename as String),
    );
  }

  final bool available;

  final String? uploadNodeUrl;

  final String? mapTileUrl;

  final String? mapAttribution;

  final bool placesEnabled;

  final int trashRetentionDays;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$available = available;
    _resultData['available'] = l$available;
    final l$uploadNodeUrl = uploadNodeUrl;
    _resultData['uploadNodeUrl'] = l$uploadNodeUrl;
    final l$mapTileUrl = mapTileUrl;
    _resultData['mapTileUrl'] = l$mapTileUrl;
    final l$mapAttribution = mapAttribution;
    _resultData['mapAttribution'] = l$mapAttribution;
    final l$placesEnabled = placesEnabled;
    _resultData['placesEnabled'] = l$placesEnabled;
    final l$trashRetentionDays = trashRetentionDays;
    _resultData['trashRetentionDays'] = l$trashRetentionDays;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$available = available;
    final l$uploadNodeUrl = uploadNodeUrl;
    final l$mapTileUrl = mapTileUrl;
    final l$mapAttribution = mapAttribution;
    final l$placesEnabled = placesEnabled;
    final l$trashRetentionDays = trashRetentionDays;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$available,
      l$uploadNodeUrl,
      l$mapTileUrl,
      l$mapAttribution,
      l$placesEnabled,
      l$trashRetentionDays,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$photoConfig$photoConfig ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$available = available;
    final lOther$available = other.available;
    if (l$available != lOther$available) {
      return false;
    }
    final l$uploadNodeUrl = uploadNodeUrl;
    final lOther$uploadNodeUrl = other.uploadNodeUrl;
    if (l$uploadNodeUrl != lOther$uploadNodeUrl) {
      return false;
    }
    final l$mapTileUrl = mapTileUrl;
    final lOther$mapTileUrl = other.mapTileUrl;
    if (l$mapTileUrl != lOther$mapTileUrl) {
      return false;
    }
    final l$mapAttribution = mapAttribution;
    final lOther$mapAttribution = other.mapAttribution;
    if (l$mapAttribution != lOther$mapAttribution) {
      return false;
    }
    final l$placesEnabled = placesEnabled;
    final lOther$placesEnabled = other.placesEnabled;
    if (l$placesEnabled != lOther$placesEnabled) {
      return false;
    }
    final l$trashRetentionDays = trashRetentionDays;
    final lOther$trashRetentionDays = other.trashRetentionDays;
    if (l$trashRetentionDays != lOther$trashRetentionDays) {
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

extension UtilityExtension$Query$photoConfig$photoConfig
    on Query$photoConfig$photoConfig {
  CopyWith$Query$photoConfig$photoConfig<Query$photoConfig$photoConfig>
  get copyWith => CopyWith$Query$photoConfig$photoConfig(this, (i) => i);
}

abstract class CopyWith$Query$photoConfig$photoConfig<TRes> {
  factory CopyWith$Query$photoConfig$photoConfig(
    Query$photoConfig$photoConfig instance,
    TRes Function(Query$photoConfig$photoConfig) then,
  ) = _CopyWithImpl$Query$photoConfig$photoConfig;

  factory CopyWith$Query$photoConfig$photoConfig.stub(TRes res) =
      _CopyWithStubImpl$Query$photoConfig$photoConfig;

  TRes call({
    bool? available,
    String? uploadNodeUrl,
    String? mapTileUrl,
    String? mapAttribution,
    bool? placesEnabled,
    int? trashRetentionDays,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$photoConfig$photoConfig<TRes>
    implements CopyWith$Query$photoConfig$photoConfig<TRes> {
  _CopyWithImpl$Query$photoConfig$photoConfig(this._instance, this._then);

  final Query$photoConfig$photoConfig _instance;

  final TRes Function(Query$photoConfig$photoConfig) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? available = _undefined,
    Object? uploadNodeUrl = _undefined,
    Object? mapTileUrl = _undefined,
    Object? mapAttribution = _undefined,
    Object? placesEnabled = _undefined,
    Object? trashRetentionDays = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$photoConfig$photoConfig(
      available: available == _undefined || available == null
          ? _instance.available
          : (available as bool),
      uploadNodeUrl: uploadNodeUrl == _undefined
          ? _instance.uploadNodeUrl
          : (uploadNodeUrl as String?),
      mapTileUrl: mapTileUrl == _undefined
          ? _instance.mapTileUrl
          : (mapTileUrl as String?),
      mapAttribution: mapAttribution == _undefined
          ? _instance.mapAttribution
          : (mapAttribution as String?),
      placesEnabled: placesEnabled == _undefined || placesEnabled == null
          ? _instance.placesEnabled
          : (placesEnabled as bool),
      trashRetentionDays:
          trashRetentionDays == _undefined || trashRetentionDays == null
          ? _instance.trashRetentionDays
          : (trashRetentionDays as int),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$photoConfig$photoConfig<TRes>
    implements CopyWith$Query$photoConfig$photoConfig<TRes> {
  _CopyWithStubImpl$Query$photoConfig$photoConfig(this._res);

  TRes _res;

  call({
    bool? available,
    String? uploadNodeUrl,
    String? mapTileUrl,
    String? mapAttribution,
    bool? placesEnabled,
    int? trashRetentionDays,
    String? $__typename,
  }) => _res;
}

class Variables$Query$photoTimelineBuckets {
  factory Variables$Query$photoTimelineBuckets({
    Input$PhotoFilterInput? filter,
  }) => Variables$Query$photoTimelineBuckets._({
    if (filter != null) r'filter': filter,
  });

  Variables$Query$photoTimelineBuckets._(this._$data);

  factory Variables$Query$photoTimelineBuckets.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('filter')) {
      final l$filter = data['filter'];
      result$data['filter'] = l$filter == null
          ? null
          : Input$PhotoFilterInput.fromJson((l$filter as Map<String, dynamic>));
    }
    return Variables$Query$photoTimelineBuckets._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$PhotoFilterInput? get filter =>
      (_$data['filter'] as Input$PhotoFilterInput?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('filter')) {
      final l$filter = filter;
      result$data['filter'] = l$filter?.toJson();
    }
    return result$data;
  }

  CopyWith$Variables$Query$photoTimelineBuckets<
    Variables$Query$photoTimelineBuckets
  >
  get copyWith => CopyWith$Variables$Query$photoTimelineBuckets(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$photoTimelineBuckets ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$filter = filter;
    final lOther$filter = other.filter;
    if (_$data.containsKey('filter') != other._$data.containsKey('filter')) {
      return false;
    }
    if (l$filter != lOther$filter) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$filter = filter;
    return Object.hashAll([_$data.containsKey('filter') ? l$filter : const {}]);
  }
}

abstract class CopyWith$Variables$Query$photoTimelineBuckets<TRes> {
  factory CopyWith$Variables$Query$photoTimelineBuckets(
    Variables$Query$photoTimelineBuckets instance,
    TRes Function(Variables$Query$photoTimelineBuckets) then,
  ) = _CopyWithImpl$Variables$Query$photoTimelineBuckets;

  factory CopyWith$Variables$Query$photoTimelineBuckets.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$photoTimelineBuckets;

  TRes call({Input$PhotoFilterInput? filter});
}

class _CopyWithImpl$Variables$Query$photoTimelineBuckets<TRes>
    implements CopyWith$Variables$Query$photoTimelineBuckets<TRes> {
  _CopyWithImpl$Variables$Query$photoTimelineBuckets(
    this._instance,
    this._then,
  );

  final Variables$Query$photoTimelineBuckets _instance;

  final TRes Function(Variables$Query$photoTimelineBuckets) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? filter = _undefined}) => _then(
    Variables$Query$photoTimelineBuckets._({
      ..._instance._$data,
      if (filter != _undefined) 'filter': (filter as Input$PhotoFilterInput?),
    }),
  );
}

class _CopyWithStubImpl$Variables$Query$photoTimelineBuckets<TRes>
    implements CopyWith$Variables$Query$photoTimelineBuckets<TRes> {
  _CopyWithStubImpl$Variables$Query$photoTimelineBuckets(this._res);

  TRes _res;

  call({Input$PhotoFilterInput? filter}) => _res;
}

class Query$photoTimelineBuckets {
  Query$photoTimelineBuckets({
    required this.photoTimelineBuckets,
    this.$__typename = 'Query',
  });

  factory Query$photoTimelineBuckets.fromJson(Map<String, dynamic> json) {
    final l$photoTimelineBuckets = json['photoTimelineBuckets'];
    final l$$__typename = json['__typename'];
    return Query$photoTimelineBuckets(
      photoTimelineBuckets: (l$photoTimelineBuckets as List<dynamic>)
          .map(
            (e) => Query$photoTimelineBuckets$photoTimelineBuckets.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Query$photoTimelineBuckets$photoTimelineBuckets>
  photoTimelineBuckets;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$photoTimelineBuckets = photoTimelineBuckets;
    _resultData['photoTimelineBuckets'] = l$photoTimelineBuckets
        .map((e) => e.toJson())
        .toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$photoTimelineBuckets = photoTimelineBuckets;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$photoTimelineBuckets.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$photoTimelineBuckets ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$photoTimelineBuckets = photoTimelineBuckets;
    final lOther$photoTimelineBuckets = other.photoTimelineBuckets;
    if (l$photoTimelineBuckets.length != lOther$photoTimelineBuckets.length) {
      return false;
    }
    for (int i = 0; i < l$photoTimelineBuckets.length; i++) {
      final l$photoTimelineBuckets$entry = l$photoTimelineBuckets[i];
      final lOther$photoTimelineBuckets$entry = lOther$photoTimelineBuckets[i];
      if (l$photoTimelineBuckets$entry != lOther$photoTimelineBuckets$entry) {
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

extension UtilityExtension$Query$photoTimelineBuckets
    on Query$photoTimelineBuckets {
  CopyWith$Query$photoTimelineBuckets<Query$photoTimelineBuckets>
  get copyWith => CopyWith$Query$photoTimelineBuckets(this, (i) => i);
}

abstract class CopyWith$Query$photoTimelineBuckets<TRes> {
  factory CopyWith$Query$photoTimelineBuckets(
    Query$photoTimelineBuckets instance,
    TRes Function(Query$photoTimelineBuckets) then,
  ) = _CopyWithImpl$Query$photoTimelineBuckets;

  factory CopyWith$Query$photoTimelineBuckets.stub(TRes res) =
      _CopyWithStubImpl$Query$photoTimelineBuckets;

  TRes call({
    List<Query$photoTimelineBuckets$photoTimelineBuckets>? photoTimelineBuckets,
    String? $__typename,
  });
  TRes photoTimelineBuckets(
    Iterable<Query$photoTimelineBuckets$photoTimelineBuckets> Function(
      Iterable<
        CopyWith$Query$photoTimelineBuckets$photoTimelineBuckets<
          Query$photoTimelineBuckets$photoTimelineBuckets
        >
      >,
    )
    _fn,
  );
}

class _CopyWithImpl$Query$photoTimelineBuckets<TRes>
    implements CopyWith$Query$photoTimelineBuckets<TRes> {
  _CopyWithImpl$Query$photoTimelineBuckets(this._instance, this._then);

  final Query$photoTimelineBuckets _instance;

  final TRes Function(Query$photoTimelineBuckets) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? photoTimelineBuckets = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$photoTimelineBuckets(
      photoTimelineBuckets:
          photoTimelineBuckets == _undefined || photoTimelineBuckets == null
          ? _instance.photoTimelineBuckets
          : (photoTimelineBuckets
                as List<Query$photoTimelineBuckets$photoTimelineBuckets>),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes photoTimelineBuckets(
    Iterable<Query$photoTimelineBuckets$photoTimelineBuckets> Function(
      Iterable<
        CopyWith$Query$photoTimelineBuckets$photoTimelineBuckets<
          Query$photoTimelineBuckets$photoTimelineBuckets
        >
      >,
    )
    _fn,
  ) => call(
    photoTimelineBuckets: _fn(
      _instance.photoTimelineBuckets.map(
        (e) => CopyWith$Query$photoTimelineBuckets$photoTimelineBuckets(
          e,
          (i) => i,
        ),
      ),
    ).toList(),
  );
}

class _CopyWithStubImpl$Query$photoTimelineBuckets<TRes>
    implements CopyWith$Query$photoTimelineBuckets<TRes> {
  _CopyWithStubImpl$Query$photoTimelineBuckets(this._res);

  TRes _res;

  call({
    List<Query$photoTimelineBuckets$photoTimelineBuckets>? photoTimelineBuckets,
    String? $__typename,
  }) => _res;

  photoTimelineBuckets(_fn) => _res;
}

const documentNodeQueryphotoTimelineBuckets = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'photoTimelineBuckets'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'filter')),
          type: NamedTypeNode(
            name: NameNode(value: 'PhotoFilterInput'),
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
            name: NameNode(value: 'photoTimelineBuckets'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'filter'),
                value: VariableNode(name: NameNode(value: 'filter')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'month'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'count'),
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
  ],
);

class Query$photoTimelineBuckets$photoTimelineBuckets {
  Query$photoTimelineBuckets$photoTimelineBuckets({
    required this.month,
    required this.count,
    this.$__typename = 'PhotoBucket',
  });

  factory Query$photoTimelineBuckets$photoTimelineBuckets.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$month = json['month'];
    final l$count = json['count'];
    final l$$__typename = json['__typename'];
    return Query$photoTimelineBuckets$photoTimelineBuckets(
      month: (l$month as String),
      count: (l$count as int),
      $__typename: (l$$__typename as String),
    );
  }

  final String month;

  final int count;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$month = month;
    _resultData['month'] = l$month;
    final l$count = count;
    _resultData['count'] = l$count;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$month = month;
    final l$count = count;
    final l$$__typename = $__typename;
    return Object.hashAll([l$month, l$count, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$photoTimelineBuckets$photoTimelineBuckets ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$month = month;
    final lOther$month = other.month;
    if (l$month != lOther$month) {
      return false;
    }
    final l$count = count;
    final lOther$count = other.count;
    if (l$count != lOther$count) {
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

extension UtilityExtension$Query$photoTimelineBuckets$photoTimelineBuckets
    on Query$photoTimelineBuckets$photoTimelineBuckets {
  CopyWith$Query$photoTimelineBuckets$photoTimelineBuckets<
    Query$photoTimelineBuckets$photoTimelineBuckets
  >
  get copyWith =>
      CopyWith$Query$photoTimelineBuckets$photoTimelineBuckets(this, (i) => i);
}

abstract class CopyWith$Query$photoTimelineBuckets$photoTimelineBuckets<TRes> {
  factory CopyWith$Query$photoTimelineBuckets$photoTimelineBuckets(
    Query$photoTimelineBuckets$photoTimelineBuckets instance,
    TRes Function(Query$photoTimelineBuckets$photoTimelineBuckets) then,
  ) = _CopyWithImpl$Query$photoTimelineBuckets$photoTimelineBuckets;

  factory CopyWith$Query$photoTimelineBuckets$photoTimelineBuckets.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$photoTimelineBuckets$photoTimelineBuckets;

  TRes call({String? month, int? count, String? $__typename});
}

class _CopyWithImpl$Query$photoTimelineBuckets$photoTimelineBuckets<TRes>
    implements CopyWith$Query$photoTimelineBuckets$photoTimelineBuckets<TRes> {
  _CopyWithImpl$Query$photoTimelineBuckets$photoTimelineBuckets(
    this._instance,
    this._then,
  );

  final Query$photoTimelineBuckets$photoTimelineBuckets _instance;

  final TRes Function(Query$photoTimelineBuckets$photoTimelineBuckets) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? month = _undefined,
    Object? count = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$photoTimelineBuckets$photoTimelineBuckets(
      month: month == _undefined || month == null
          ? _instance.month
          : (month as String),
      count: count == _undefined || count == null
          ? _instance.count
          : (count as int),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$photoTimelineBuckets$photoTimelineBuckets<TRes>
    implements CopyWith$Query$photoTimelineBuckets$photoTimelineBuckets<TRes> {
  _CopyWithStubImpl$Query$photoTimelineBuckets$photoTimelineBuckets(this._res);

  TRes _res;

  call({String? month, int? count, String? $__typename}) => _res;
}

class Variables$Query$photoTimeline {
  factory Variables$Query$photoTimeline({
    Input$PhotoFilterInput? filter,
    required String month,
  }) => Variables$Query$photoTimeline._({
    if (filter != null) r'filter': filter,
    r'month': month,
  });

  Variables$Query$photoTimeline._(this._$data);

  factory Variables$Query$photoTimeline.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('filter')) {
      final l$filter = data['filter'];
      result$data['filter'] = l$filter == null
          ? null
          : Input$PhotoFilterInput.fromJson((l$filter as Map<String, dynamic>));
    }
    final l$month = data['month'];
    result$data['month'] = (l$month as String);
    return Variables$Query$photoTimeline._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$PhotoFilterInput? get filter =>
      (_$data['filter'] as Input$PhotoFilterInput?);

  String get month => (_$data['month'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('filter')) {
      final l$filter = filter;
      result$data['filter'] = l$filter?.toJson();
    }
    final l$month = month;
    result$data['month'] = l$month;
    return result$data;
  }

  CopyWith$Variables$Query$photoTimeline<Variables$Query$photoTimeline>
  get copyWith => CopyWith$Variables$Query$photoTimeline(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$photoTimeline ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$filter = filter;
    final lOther$filter = other.filter;
    if (_$data.containsKey('filter') != other._$data.containsKey('filter')) {
      return false;
    }
    if (l$filter != lOther$filter) {
      return false;
    }
    final l$month = month;
    final lOther$month = other.month;
    if (l$month != lOther$month) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$filter = filter;
    final l$month = month;
    return Object.hashAll([
      _$data.containsKey('filter') ? l$filter : const {},
      l$month,
    ]);
  }
}

abstract class CopyWith$Variables$Query$photoTimeline<TRes> {
  factory CopyWith$Variables$Query$photoTimeline(
    Variables$Query$photoTimeline instance,
    TRes Function(Variables$Query$photoTimeline) then,
  ) = _CopyWithImpl$Variables$Query$photoTimeline;

  factory CopyWith$Variables$Query$photoTimeline.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$photoTimeline;

  TRes call({Input$PhotoFilterInput? filter, String? month});
}

class _CopyWithImpl$Variables$Query$photoTimeline<TRes>
    implements CopyWith$Variables$Query$photoTimeline<TRes> {
  _CopyWithImpl$Variables$Query$photoTimeline(this._instance, this._then);

  final Variables$Query$photoTimeline _instance;

  final TRes Function(Variables$Query$photoTimeline) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? filter = _undefined, Object? month = _undefined}) => _then(
    Variables$Query$photoTimeline._({
      ..._instance._$data,
      if (filter != _undefined) 'filter': (filter as Input$PhotoFilterInput?),
      if (month != _undefined && month != null) 'month': (month as String),
    }),
  );
}

class _CopyWithStubImpl$Variables$Query$photoTimeline<TRes>
    implements CopyWith$Variables$Query$photoTimeline<TRes> {
  _CopyWithStubImpl$Variables$Query$photoTimeline(this._res);

  TRes _res;

  call({Input$PhotoFilterInput? filter, String? month}) => _res;
}

class Query$photoTimeline {
  Query$photoTimeline({
    required this.photoTimeline,
    this.$__typename = 'Query',
  });

  factory Query$photoTimeline.fromJson(Map<String, dynamic> json) {
    final l$photoTimeline = json['photoTimeline'];
    final l$$__typename = json['__typename'];
    return Query$photoTimeline(
      photoTimeline: (l$photoTimeline as List<dynamic>)
          .map(
            (e) => Fragment$fragmentPhoto.fromJson((e as Map<String, dynamic>)),
          )
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Fragment$fragmentPhoto> photoTimeline;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$photoTimeline = photoTimeline;
    _resultData['photoTimeline'] = l$photoTimeline
        .map((e) => e.toJson())
        .toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$photoTimeline = photoTimeline;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$photoTimeline.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$photoTimeline || runtimeType != other.runtimeType) {
      return false;
    }
    final l$photoTimeline = photoTimeline;
    final lOther$photoTimeline = other.photoTimeline;
    if (l$photoTimeline.length != lOther$photoTimeline.length) {
      return false;
    }
    for (int i = 0; i < l$photoTimeline.length; i++) {
      final l$photoTimeline$entry = l$photoTimeline[i];
      final lOther$photoTimeline$entry = lOther$photoTimeline[i];
      if (l$photoTimeline$entry != lOther$photoTimeline$entry) {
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

extension UtilityExtension$Query$photoTimeline on Query$photoTimeline {
  CopyWith$Query$photoTimeline<Query$photoTimeline> get copyWith =>
      CopyWith$Query$photoTimeline(this, (i) => i);
}

abstract class CopyWith$Query$photoTimeline<TRes> {
  factory CopyWith$Query$photoTimeline(
    Query$photoTimeline instance,
    TRes Function(Query$photoTimeline) then,
  ) = _CopyWithImpl$Query$photoTimeline;

  factory CopyWith$Query$photoTimeline.stub(TRes res) =
      _CopyWithStubImpl$Query$photoTimeline;

  TRes call({List<Fragment$fragmentPhoto>? photoTimeline, String? $__typename});
  TRes photoTimeline(
    Iterable<Fragment$fragmentPhoto> Function(
      Iterable<CopyWith$Fragment$fragmentPhoto<Fragment$fragmentPhoto>>,
    )
    _fn,
  );
}

class _CopyWithImpl$Query$photoTimeline<TRes>
    implements CopyWith$Query$photoTimeline<TRes> {
  _CopyWithImpl$Query$photoTimeline(this._instance, this._then);

  final Query$photoTimeline _instance;

  final TRes Function(Query$photoTimeline) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? photoTimeline = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$photoTimeline(
      photoTimeline: photoTimeline == _undefined || photoTimeline == null
          ? _instance.photoTimeline
          : (photoTimeline as List<Fragment$fragmentPhoto>),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes photoTimeline(
    Iterable<Fragment$fragmentPhoto> Function(
      Iterable<CopyWith$Fragment$fragmentPhoto<Fragment$fragmentPhoto>>,
    )
    _fn,
  ) => call(
    photoTimeline: _fn(
      _instance.photoTimeline.map(
        (e) => CopyWith$Fragment$fragmentPhoto(e, (i) => i),
      ),
    ).toList(),
  );
}

class _CopyWithStubImpl$Query$photoTimeline<TRes>
    implements CopyWith$Query$photoTimeline<TRes> {
  _CopyWithStubImpl$Query$photoTimeline(this._res);

  TRes _res;

  call({List<Fragment$fragmentPhoto>? photoTimeline, String? $__typename}) =>
      _res;

  photoTimeline(_fn) => _res;
}

const documentNodeQueryphotoTimeline = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'photoTimeline'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'filter')),
          type: NamedTypeNode(
            name: NameNode(value: 'PhotoFilterInput'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'month')),
          type: NamedTypeNode(name: NameNode(value: 'String'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'photoTimeline'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'filter'),
                value: VariableNode(name: NameNode(value: 'filter')),
              ),
              ArgumentNode(
                name: NameNode(value: 'month'),
                value: VariableNode(name: NameNode(value: 'month')),
              ),
            ],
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
            name: NameNode(value: '__typename'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
        ],
      ),
    ),
    fragmentDefinitionfragmentPhoto,
  ],
);

class Variables$Query$recentPhotos {
  factory Variables$Query$recentPhotos({
    Input$PhotoFilterInput? filter,
    int? limit,
  }) => Variables$Query$recentPhotos._({
    if (filter != null) r'filter': filter,
    if (limit != null) r'limit': limit,
  });

  Variables$Query$recentPhotos._(this._$data);

  factory Variables$Query$recentPhotos.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('filter')) {
      final l$filter = data['filter'];
      result$data['filter'] = l$filter == null
          ? null
          : Input$PhotoFilterInput.fromJson((l$filter as Map<String, dynamic>));
    }
    if (data.containsKey('limit')) {
      final l$limit = data['limit'];
      result$data['limit'] = (l$limit as int?);
    }
    return Variables$Query$recentPhotos._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$PhotoFilterInput? get filter =>
      (_$data['filter'] as Input$PhotoFilterInput?);

  int? get limit => (_$data['limit'] as int?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('filter')) {
      final l$filter = filter;
      result$data['filter'] = l$filter?.toJson();
    }
    if (_$data.containsKey('limit')) {
      final l$limit = limit;
      result$data['limit'] = l$limit;
    }
    return result$data;
  }

  CopyWith$Variables$Query$recentPhotos<Variables$Query$recentPhotos>
  get copyWith => CopyWith$Variables$Query$recentPhotos(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$recentPhotos ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$filter = filter;
    final lOther$filter = other.filter;
    if (_$data.containsKey('filter') != other._$data.containsKey('filter')) {
      return false;
    }
    if (l$filter != lOther$filter) {
      return false;
    }
    final l$limit = limit;
    final lOther$limit = other.limit;
    if (_$data.containsKey('limit') != other._$data.containsKey('limit')) {
      return false;
    }
    if (l$limit != lOther$limit) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$filter = filter;
    final l$limit = limit;
    return Object.hashAll([
      _$data.containsKey('filter') ? l$filter : const {},
      _$data.containsKey('limit') ? l$limit : const {},
    ]);
  }
}

abstract class CopyWith$Variables$Query$recentPhotos<TRes> {
  factory CopyWith$Variables$Query$recentPhotos(
    Variables$Query$recentPhotos instance,
    TRes Function(Variables$Query$recentPhotos) then,
  ) = _CopyWithImpl$Variables$Query$recentPhotos;

  factory CopyWith$Variables$Query$recentPhotos.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$recentPhotos;

  TRes call({Input$PhotoFilterInput? filter, int? limit});
}

class _CopyWithImpl$Variables$Query$recentPhotos<TRes>
    implements CopyWith$Variables$Query$recentPhotos<TRes> {
  _CopyWithImpl$Variables$Query$recentPhotos(this._instance, this._then);

  final Variables$Query$recentPhotos _instance;

  final TRes Function(Variables$Query$recentPhotos) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? filter = _undefined, Object? limit = _undefined}) => _then(
    Variables$Query$recentPhotos._({
      ..._instance._$data,
      if (filter != _undefined) 'filter': (filter as Input$PhotoFilterInput?),
      if (limit != _undefined) 'limit': (limit as int?),
    }),
  );
}

class _CopyWithStubImpl$Variables$Query$recentPhotos<TRes>
    implements CopyWith$Variables$Query$recentPhotos<TRes> {
  _CopyWithStubImpl$Variables$Query$recentPhotos(this._res);

  TRes _res;

  call({Input$PhotoFilterInput? filter, int? limit}) => _res;
}

class Query$recentPhotos {
  Query$recentPhotos({required this.recentPhotos, this.$__typename = 'Query'});

  factory Query$recentPhotos.fromJson(Map<String, dynamic> json) {
    final l$recentPhotos = json['recentPhotos'];
    final l$$__typename = json['__typename'];
    return Query$recentPhotos(
      recentPhotos: (l$recentPhotos as List<dynamic>)
          .map(
            (e) => Fragment$fragmentPhoto.fromJson((e as Map<String, dynamic>)),
          )
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Fragment$fragmentPhoto> recentPhotos;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$recentPhotos = recentPhotos;
    _resultData['recentPhotos'] = l$recentPhotos
        .map((e) => e.toJson())
        .toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$recentPhotos = recentPhotos;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$recentPhotos.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$recentPhotos || runtimeType != other.runtimeType) {
      return false;
    }
    final l$recentPhotos = recentPhotos;
    final lOther$recentPhotos = other.recentPhotos;
    if (l$recentPhotos.length != lOther$recentPhotos.length) {
      return false;
    }
    for (int i = 0; i < l$recentPhotos.length; i++) {
      final l$recentPhotos$entry = l$recentPhotos[i];
      final lOther$recentPhotos$entry = lOther$recentPhotos[i];
      if (l$recentPhotos$entry != lOther$recentPhotos$entry) {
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

extension UtilityExtension$Query$recentPhotos on Query$recentPhotos {
  CopyWith$Query$recentPhotos<Query$recentPhotos> get copyWith =>
      CopyWith$Query$recentPhotos(this, (i) => i);
}

abstract class CopyWith$Query$recentPhotos<TRes> {
  factory CopyWith$Query$recentPhotos(
    Query$recentPhotos instance,
    TRes Function(Query$recentPhotos) then,
  ) = _CopyWithImpl$Query$recentPhotos;

  factory CopyWith$Query$recentPhotos.stub(TRes res) =
      _CopyWithStubImpl$Query$recentPhotos;

  TRes call({List<Fragment$fragmentPhoto>? recentPhotos, String? $__typename});
  TRes recentPhotos(
    Iterable<Fragment$fragmentPhoto> Function(
      Iterable<CopyWith$Fragment$fragmentPhoto<Fragment$fragmentPhoto>>,
    )
    _fn,
  );
}

class _CopyWithImpl$Query$recentPhotos<TRes>
    implements CopyWith$Query$recentPhotos<TRes> {
  _CopyWithImpl$Query$recentPhotos(this._instance, this._then);

  final Query$recentPhotos _instance;

  final TRes Function(Query$recentPhotos) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? recentPhotos = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$recentPhotos(
      recentPhotos: recentPhotos == _undefined || recentPhotos == null
          ? _instance.recentPhotos
          : (recentPhotos as List<Fragment$fragmentPhoto>),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes recentPhotos(
    Iterable<Fragment$fragmentPhoto> Function(
      Iterable<CopyWith$Fragment$fragmentPhoto<Fragment$fragmentPhoto>>,
    )
    _fn,
  ) => call(
    recentPhotos: _fn(
      _instance.recentPhotos.map(
        (e) => CopyWith$Fragment$fragmentPhoto(e, (i) => i),
      ),
    ).toList(),
  );
}

class _CopyWithStubImpl$Query$recentPhotos<TRes>
    implements CopyWith$Query$recentPhotos<TRes> {
  _CopyWithStubImpl$Query$recentPhotos(this._res);

  TRes _res;

  call({List<Fragment$fragmentPhoto>? recentPhotos, String? $__typename}) =>
      _res;

  recentPhotos(_fn) => _res;
}

const documentNodeQueryrecentPhotos = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'recentPhotos'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'filter')),
          type: NamedTypeNode(
            name: NameNode(value: 'PhotoFilterInput'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'limit')),
          type: NamedTypeNode(name: NameNode(value: 'Int'), isNonNull: false),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'recentPhotos'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'filter'),
                value: VariableNode(name: NameNode(value: 'filter')),
              ),
              ArgumentNode(
                name: NameNode(value: 'limit'),
                value: VariableNode(name: NameNode(value: 'limit')),
              ),
            ],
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
            name: NameNode(value: '__typename'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
        ],
      ),
    ),
    fragmentDefinitionfragmentPhoto,
  ],
);

class Variables$Query$photoDetail {
  factory Variables$Query$photoDetail({required String id}) =>
      Variables$Query$photoDetail._({r'id': id});

  Variables$Query$photoDetail._(this._$data);

  factory Variables$Query$photoDetail.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$id = data['id'];
    result$data['id'] = (l$id as String);
    return Variables$Query$photoDetail._(result$data);
  }

  Map<String, dynamic> _$data;

  String get id => (_$data['id'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$id = id;
    result$data['id'] = l$id;
    return result$data;
  }

  CopyWith$Variables$Query$photoDetail<Variables$Query$photoDetail>
  get copyWith => CopyWith$Variables$Query$photoDetail(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$photoDetail ||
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

abstract class CopyWith$Variables$Query$photoDetail<TRes> {
  factory CopyWith$Variables$Query$photoDetail(
    Variables$Query$photoDetail instance,
    TRes Function(Variables$Query$photoDetail) then,
  ) = _CopyWithImpl$Variables$Query$photoDetail;

  factory CopyWith$Variables$Query$photoDetail.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$photoDetail;

  TRes call({String? id});
}

class _CopyWithImpl$Variables$Query$photoDetail<TRes>
    implements CopyWith$Variables$Query$photoDetail<TRes> {
  _CopyWithImpl$Variables$Query$photoDetail(this._instance, this._then);

  final Variables$Query$photoDetail _instance;

  final TRes Function(Variables$Query$photoDetail) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? id = _undefined}) => _then(
    Variables$Query$photoDetail._({
      ..._instance._$data,
      if (id != _undefined && id != null) 'id': (id as String),
    }),
  );
}

class _CopyWithStubImpl$Variables$Query$photoDetail<TRes>
    implements CopyWith$Variables$Query$photoDetail<TRes> {
  _CopyWithStubImpl$Variables$Query$photoDetail(this._res);

  TRes _res;

  call({String? id}) => _res;
}

class Query$photoDetail {
  Query$photoDetail({this.photo, this.$__typename = 'Query'});

  factory Query$photoDetail.fromJson(Map<String, dynamic> json) {
    final l$photo = json['photo'];
    final l$$__typename = json['__typename'];
    return Query$photoDetail(
      photo: l$photo == null
          ? null
          : Fragment$fragmentPhotoDetail.fromJson(
              (l$photo as Map<String, dynamic>),
            ),
      $__typename: (l$$__typename as String),
    );
  }

  final Fragment$fragmentPhotoDetail? photo;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$photo = photo;
    _resultData['photo'] = l$photo?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$photo = photo;
    final l$$__typename = $__typename;
    return Object.hashAll([l$photo, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$photoDetail || runtimeType != other.runtimeType) {
      return false;
    }
    final l$photo = photo;
    final lOther$photo = other.photo;
    if (l$photo != lOther$photo) {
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

extension UtilityExtension$Query$photoDetail on Query$photoDetail {
  CopyWith$Query$photoDetail<Query$photoDetail> get copyWith =>
      CopyWith$Query$photoDetail(this, (i) => i);
}

abstract class CopyWith$Query$photoDetail<TRes> {
  factory CopyWith$Query$photoDetail(
    Query$photoDetail instance,
    TRes Function(Query$photoDetail) then,
  ) = _CopyWithImpl$Query$photoDetail;

  factory CopyWith$Query$photoDetail.stub(TRes res) =
      _CopyWithStubImpl$Query$photoDetail;

  TRes call({Fragment$fragmentPhotoDetail? photo, String? $__typename});
  CopyWith$Fragment$fragmentPhotoDetail<TRes> get photo;
}

class _CopyWithImpl$Query$photoDetail<TRes>
    implements CopyWith$Query$photoDetail<TRes> {
  _CopyWithImpl$Query$photoDetail(this._instance, this._then);

  final Query$photoDetail _instance;

  final TRes Function(Query$photoDetail) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? photo = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Query$photoDetail(
          photo: photo == _undefined
              ? _instance.photo
              : (photo as Fragment$fragmentPhotoDetail?),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );

  CopyWith$Fragment$fragmentPhotoDetail<TRes> get photo {
    final local$photo = _instance.photo;
    return local$photo == null
        ? CopyWith$Fragment$fragmentPhotoDetail.stub(_then(_instance))
        : CopyWith$Fragment$fragmentPhotoDetail(
            local$photo,
            (e) => call(photo: e),
          );
  }
}

class _CopyWithStubImpl$Query$photoDetail<TRes>
    implements CopyWith$Query$photoDetail<TRes> {
  _CopyWithStubImpl$Query$photoDetail(this._res);

  TRes _res;

  call({Fragment$fragmentPhotoDetail? photo, String? $__typename}) => _res;

  CopyWith$Fragment$fragmentPhotoDetail<TRes> get photo =>
      CopyWith$Fragment$fragmentPhotoDetail.stub(_res);
}

const documentNodeQueryphotoDetail = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'photoDetail'),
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
            name: NameNode(value: 'photo'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'id'),
                value: VariableNode(name: NameNode(value: 'id')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FragmentSpreadNode(
                  name: NameNode(value: 'fragmentPhotoDetail'),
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
    fragmentDefinitionfragmentPhotoDetail,
    fragmentDefinitionfragmentPhoto,
  ],
);

class Variables$Query$photoFolders {
  factory Variables$Query$photoFolders({Enum$PhotoScope? scope}) =>
      Variables$Query$photoFolders._({if (scope != null) r'scope': scope});

  Variables$Query$photoFolders._(this._$data);

  factory Variables$Query$photoFolders.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('scope')) {
      final l$scope = data['scope'];
      result$data['scope'] = l$scope == null
          ? null
          : fromJson$Enum$PhotoScope((l$scope as String));
    }
    return Variables$Query$photoFolders._(result$data);
  }

  Map<String, dynamic> _$data;

  Enum$PhotoScope? get scope => (_$data['scope'] as Enum$PhotoScope?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('scope')) {
      final l$scope = scope;
      result$data['scope'] = l$scope == null
          ? null
          : toJson$Enum$PhotoScope(l$scope);
    }
    return result$data;
  }

  CopyWith$Variables$Query$photoFolders<Variables$Query$photoFolders>
  get copyWith => CopyWith$Variables$Query$photoFolders(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$photoFolders ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$scope = scope;
    final lOther$scope = other.scope;
    if (_$data.containsKey('scope') != other._$data.containsKey('scope')) {
      return false;
    }
    if (l$scope != lOther$scope) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$scope = scope;
    return Object.hashAll([_$data.containsKey('scope') ? l$scope : const {}]);
  }
}

abstract class CopyWith$Variables$Query$photoFolders<TRes> {
  factory CopyWith$Variables$Query$photoFolders(
    Variables$Query$photoFolders instance,
    TRes Function(Variables$Query$photoFolders) then,
  ) = _CopyWithImpl$Variables$Query$photoFolders;

  factory CopyWith$Variables$Query$photoFolders.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$photoFolders;

  TRes call({Enum$PhotoScope? scope});
}

class _CopyWithImpl$Variables$Query$photoFolders<TRes>
    implements CopyWith$Variables$Query$photoFolders<TRes> {
  _CopyWithImpl$Variables$Query$photoFolders(this._instance, this._then);

  final Variables$Query$photoFolders _instance;

  final TRes Function(Variables$Query$photoFolders) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? scope = _undefined}) => _then(
    Variables$Query$photoFolders._({
      ..._instance._$data,
      if (scope != _undefined) 'scope': (scope as Enum$PhotoScope?),
    }),
  );
}

class _CopyWithStubImpl$Variables$Query$photoFolders<TRes>
    implements CopyWith$Variables$Query$photoFolders<TRes> {
  _CopyWithStubImpl$Variables$Query$photoFolders(this._res);

  TRes _res;

  call({Enum$PhotoScope? scope}) => _res;
}

class Query$photoFolders {
  Query$photoFolders({required this.photoFolders, this.$__typename = 'Query'});

  factory Query$photoFolders.fromJson(Map<String, dynamic> json) {
    final l$photoFolders = json['photoFolders'];
    final l$$__typename = json['__typename'];
    return Query$photoFolders(
      photoFolders: (l$photoFolders as List<dynamic>)
          .map(
            (e) => Query$photoFolders$photoFolders.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Query$photoFolders$photoFolders> photoFolders;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$photoFolders = photoFolders;
    _resultData['photoFolders'] = l$photoFolders
        .map((e) => e.toJson())
        .toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$photoFolders = photoFolders;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$photoFolders.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$photoFolders || runtimeType != other.runtimeType) {
      return false;
    }
    final l$photoFolders = photoFolders;
    final lOther$photoFolders = other.photoFolders;
    if (l$photoFolders.length != lOther$photoFolders.length) {
      return false;
    }
    for (int i = 0; i < l$photoFolders.length; i++) {
      final l$photoFolders$entry = l$photoFolders[i];
      final lOther$photoFolders$entry = lOther$photoFolders[i];
      if (l$photoFolders$entry != lOther$photoFolders$entry) {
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

extension UtilityExtension$Query$photoFolders on Query$photoFolders {
  CopyWith$Query$photoFolders<Query$photoFolders> get copyWith =>
      CopyWith$Query$photoFolders(this, (i) => i);
}

abstract class CopyWith$Query$photoFolders<TRes> {
  factory CopyWith$Query$photoFolders(
    Query$photoFolders instance,
    TRes Function(Query$photoFolders) then,
  ) = _CopyWithImpl$Query$photoFolders;

  factory CopyWith$Query$photoFolders.stub(TRes res) =
      _CopyWithStubImpl$Query$photoFolders;

  TRes call({
    List<Query$photoFolders$photoFolders>? photoFolders,
    String? $__typename,
  });
  TRes photoFolders(
    Iterable<Query$photoFolders$photoFolders> Function(
      Iterable<
        CopyWith$Query$photoFolders$photoFolders<
          Query$photoFolders$photoFolders
        >
      >,
    )
    _fn,
  );
}

class _CopyWithImpl$Query$photoFolders<TRes>
    implements CopyWith$Query$photoFolders<TRes> {
  _CopyWithImpl$Query$photoFolders(this._instance, this._then);

  final Query$photoFolders _instance;

  final TRes Function(Query$photoFolders) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? photoFolders = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$photoFolders(
      photoFolders: photoFolders == _undefined || photoFolders == null
          ? _instance.photoFolders
          : (photoFolders as List<Query$photoFolders$photoFolders>),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes photoFolders(
    Iterable<Query$photoFolders$photoFolders> Function(
      Iterable<
        CopyWith$Query$photoFolders$photoFolders<
          Query$photoFolders$photoFolders
        >
      >,
    )
    _fn,
  ) => call(
    photoFolders: _fn(
      _instance.photoFolders.map(
        (e) => CopyWith$Query$photoFolders$photoFolders(e, (i) => i),
      ),
    ).toList(),
  );
}

class _CopyWithStubImpl$Query$photoFolders<TRes>
    implements CopyWith$Query$photoFolders<TRes> {
  _CopyWithStubImpl$Query$photoFolders(this._res);

  TRes _res;

  call({
    List<Query$photoFolders$photoFolders>? photoFolders,
    String? $__typename,
  }) => _res;

  photoFolders(_fn) => _res;
}

const documentNodeQueryphotoFolders = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'photoFolders'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'scope')),
          type: NamedTypeNode(
            name: NameNode(value: 'PhotoScope'),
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
            name: NameNode(value: 'photoFolders'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'scope'),
                value: VariableNode(name: NameNode(value: 'scope')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'directoryId'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'path'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'count'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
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
    fragmentDefinitionfragmentPhoto,
  ],
);

class Query$photoFolders$photoFolders {
  Query$photoFolders$photoFolders({
    required this.directoryId,
    required this.path,
    required this.count,
    this.cover,
    this.$__typename = 'PhotoFolder',
  });

  factory Query$photoFolders$photoFolders.fromJson(Map<String, dynamic> json) {
    final l$directoryId = json['directoryId'];
    final l$path = json['path'];
    final l$count = json['count'];
    final l$cover = json['cover'];
    final l$$__typename = json['__typename'];
    return Query$photoFolders$photoFolders(
      directoryId: (l$directoryId as String),
      path: (l$path as String),
      count: (l$count as int),
      cover: l$cover == null
          ? null
          : Fragment$fragmentPhoto.fromJson((l$cover as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final String directoryId;

  final String path;

  final int count;

  final Fragment$fragmentPhoto? cover;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$directoryId = directoryId;
    _resultData['directoryId'] = l$directoryId;
    final l$path = path;
    _resultData['path'] = l$path;
    final l$count = count;
    _resultData['count'] = l$count;
    final l$cover = cover;
    _resultData['cover'] = l$cover?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$directoryId = directoryId;
    final l$path = path;
    final l$count = count;
    final l$cover = cover;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$directoryId,
      l$path,
      l$count,
      l$cover,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$photoFolders$photoFolders ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$directoryId = directoryId;
    final lOther$directoryId = other.directoryId;
    if (l$directoryId != lOther$directoryId) {
      return false;
    }
    final l$path = path;
    final lOther$path = other.path;
    if (l$path != lOther$path) {
      return false;
    }
    final l$count = count;
    final lOther$count = other.count;
    if (l$count != lOther$count) {
      return false;
    }
    final l$cover = cover;
    final lOther$cover = other.cover;
    if (l$cover != lOther$cover) {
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

extension UtilityExtension$Query$photoFolders$photoFolders
    on Query$photoFolders$photoFolders {
  CopyWith$Query$photoFolders$photoFolders<Query$photoFolders$photoFolders>
  get copyWith => CopyWith$Query$photoFolders$photoFolders(this, (i) => i);
}

abstract class CopyWith$Query$photoFolders$photoFolders<TRes> {
  factory CopyWith$Query$photoFolders$photoFolders(
    Query$photoFolders$photoFolders instance,
    TRes Function(Query$photoFolders$photoFolders) then,
  ) = _CopyWithImpl$Query$photoFolders$photoFolders;

  factory CopyWith$Query$photoFolders$photoFolders.stub(TRes res) =
      _CopyWithStubImpl$Query$photoFolders$photoFolders;

  TRes call({
    String? directoryId,
    String? path,
    int? count,
    Fragment$fragmentPhoto? cover,
    String? $__typename,
  });
  CopyWith$Fragment$fragmentPhoto<TRes> get cover;
}

class _CopyWithImpl$Query$photoFolders$photoFolders<TRes>
    implements CopyWith$Query$photoFolders$photoFolders<TRes> {
  _CopyWithImpl$Query$photoFolders$photoFolders(this._instance, this._then);

  final Query$photoFolders$photoFolders _instance;

  final TRes Function(Query$photoFolders$photoFolders) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? directoryId = _undefined,
    Object? path = _undefined,
    Object? count = _undefined,
    Object? cover = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$photoFolders$photoFolders(
      directoryId: directoryId == _undefined || directoryId == null
          ? _instance.directoryId
          : (directoryId as String),
      path: path == _undefined || path == null
          ? _instance.path
          : (path as String),
      count: count == _undefined || count == null
          ? _instance.count
          : (count as int),
      cover: cover == _undefined
          ? _instance.cover
          : (cover as Fragment$fragmentPhoto?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Fragment$fragmentPhoto<TRes> get cover {
    final local$cover = _instance.cover;
    return local$cover == null
        ? CopyWith$Fragment$fragmentPhoto.stub(_then(_instance))
        : CopyWith$Fragment$fragmentPhoto(local$cover, (e) => call(cover: e));
  }
}

class _CopyWithStubImpl$Query$photoFolders$photoFolders<TRes>
    implements CopyWith$Query$photoFolders$photoFolders<TRes> {
  _CopyWithStubImpl$Query$photoFolders$photoFolders(this._res);

  TRes _res;

  call({
    String? directoryId,
    String? path,
    int? count,
    Fragment$fragmentPhoto? cover,
    String? $__typename,
  }) => _res;

  CopyWith$Fragment$fragmentPhoto<TRes> get cover =>
      CopyWith$Fragment$fragmentPhoto.stub(_res);
}

class Query$photoAlbums {
  Query$photoAlbums({required this.photoAlbums, this.$__typename = 'Query'});

  factory Query$photoAlbums.fromJson(Map<String, dynamic> json) {
    final l$photoAlbums = json['photoAlbums'];
    final l$$__typename = json['__typename'];
    return Query$photoAlbums(
      photoAlbums: (l$photoAlbums as List<dynamic>)
          .map(
            (e) => Fragment$fragmentPhotoAlbum.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Fragment$fragmentPhotoAlbum> photoAlbums;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$photoAlbums = photoAlbums;
    _resultData['photoAlbums'] = l$photoAlbums.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$photoAlbums = photoAlbums;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$photoAlbums.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$photoAlbums || runtimeType != other.runtimeType) {
      return false;
    }
    final l$photoAlbums = photoAlbums;
    final lOther$photoAlbums = other.photoAlbums;
    if (l$photoAlbums.length != lOther$photoAlbums.length) {
      return false;
    }
    for (int i = 0; i < l$photoAlbums.length; i++) {
      final l$photoAlbums$entry = l$photoAlbums[i];
      final lOther$photoAlbums$entry = lOther$photoAlbums[i];
      if (l$photoAlbums$entry != lOther$photoAlbums$entry) {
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

extension UtilityExtension$Query$photoAlbums on Query$photoAlbums {
  CopyWith$Query$photoAlbums<Query$photoAlbums> get copyWith =>
      CopyWith$Query$photoAlbums(this, (i) => i);
}

abstract class CopyWith$Query$photoAlbums<TRes> {
  factory CopyWith$Query$photoAlbums(
    Query$photoAlbums instance,
    TRes Function(Query$photoAlbums) then,
  ) = _CopyWithImpl$Query$photoAlbums;

  factory CopyWith$Query$photoAlbums.stub(TRes res) =
      _CopyWithStubImpl$Query$photoAlbums;

  TRes call({
    List<Fragment$fragmentPhotoAlbum>? photoAlbums,
    String? $__typename,
  });
  TRes photoAlbums(
    Iterable<Fragment$fragmentPhotoAlbum> Function(
      Iterable<
        CopyWith$Fragment$fragmentPhotoAlbum<Fragment$fragmentPhotoAlbum>
      >,
    )
    _fn,
  );
}

class _CopyWithImpl$Query$photoAlbums<TRes>
    implements CopyWith$Query$photoAlbums<TRes> {
  _CopyWithImpl$Query$photoAlbums(this._instance, this._then);

  final Query$photoAlbums _instance;

  final TRes Function(Query$photoAlbums) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? photoAlbums = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$photoAlbums(
      photoAlbums: photoAlbums == _undefined || photoAlbums == null
          ? _instance.photoAlbums
          : (photoAlbums as List<Fragment$fragmentPhotoAlbum>),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes photoAlbums(
    Iterable<Fragment$fragmentPhotoAlbum> Function(
      Iterable<
        CopyWith$Fragment$fragmentPhotoAlbum<Fragment$fragmentPhotoAlbum>
      >,
    )
    _fn,
  ) => call(
    photoAlbums: _fn(
      _instance.photoAlbums.map(
        (e) => CopyWith$Fragment$fragmentPhotoAlbum(e, (i) => i),
      ),
    ).toList(),
  );
}

class _CopyWithStubImpl$Query$photoAlbums<TRes>
    implements CopyWith$Query$photoAlbums<TRes> {
  _CopyWithStubImpl$Query$photoAlbums(this._res);

  TRes _res;

  call({List<Fragment$fragmentPhotoAlbum>? photoAlbums, String? $__typename}) =>
      _res;

  photoAlbums(_fn) => _res;
}

const documentNodeQueryphotoAlbums = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'photoAlbums'),
      variableDefinitions: [],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'photoAlbums'),
            alias: null,
            arguments: [],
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

class Variables$Query$photoAlbum {
  factory Variables$Query$photoAlbum({required String id}) =>
      Variables$Query$photoAlbum._({r'id': id});

  Variables$Query$photoAlbum._(this._$data);

  factory Variables$Query$photoAlbum.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$id = data['id'];
    result$data['id'] = (l$id as String);
    return Variables$Query$photoAlbum._(result$data);
  }

  Map<String, dynamic> _$data;

  String get id => (_$data['id'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$id = id;
    result$data['id'] = l$id;
    return result$data;
  }

  CopyWith$Variables$Query$photoAlbum<Variables$Query$photoAlbum>
  get copyWith => CopyWith$Variables$Query$photoAlbum(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$photoAlbum ||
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

abstract class CopyWith$Variables$Query$photoAlbum<TRes> {
  factory CopyWith$Variables$Query$photoAlbum(
    Variables$Query$photoAlbum instance,
    TRes Function(Variables$Query$photoAlbum) then,
  ) = _CopyWithImpl$Variables$Query$photoAlbum;

  factory CopyWith$Variables$Query$photoAlbum.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$photoAlbum;

  TRes call({String? id});
}

class _CopyWithImpl$Variables$Query$photoAlbum<TRes>
    implements CopyWith$Variables$Query$photoAlbum<TRes> {
  _CopyWithImpl$Variables$Query$photoAlbum(this._instance, this._then);

  final Variables$Query$photoAlbum _instance;

  final TRes Function(Variables$Query$photoAlbum) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? id = _undefined}) => _then(
    Variables$Query$photoAlbum._({
      ..._instance._$data,
      if (id != _undefined && id != null) 'id': (id as String),
    }),
  );
}

class _CopyWithStubImpl$Variables$Query$photoAlbum<TRes>
    implements CopyWith$Variables$Query$photoAlbum<TRes> {
  _CopyWithStubImpl$Variables$Query$photoAlbum(this._res);

  TRes _res;

  call({String? id}) => _res;
}

class Query$photoAlbum {
  Query$photoAlbum({this.photoAlbum, this.$__typename = 'Query'});

  factory Query$photoAlbum.fromJson(Map<String, dynamic> json) {
    final l$photoAlbum = json['photoAlbum'];
    final l$$__typename = json['__typename'];
    return Query$photoAlbum(
      photoAlbum: l$photoAlbum == null
          ? null
          : Fragment$fragmentPhotoAlbum.fromJson(
              (l$photoAlbum as Map<String, dynamic>),
            ),
      $__typename: (l$$__typename as String),
    );
  }

  final Fragment$fragmentPhotoAlbum? photoAlbum;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$photoAlbum = photoAlbum;
    _resultData['photoAlbum'] = l$photoAlbum?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$photoAlbum = photoAlbum;
    final l$$__typename = $__typename;
    return Object.hashAll([l$photoAlbum, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$photoAlbum || runtimeType != other.runtimeType) {
      return false;
    }
    final l$photoAlbum = photoAlbum;
    final lOther$photoAlbum = other.photoAlbum;
    if (l$photoAlbum != lOther$photoAlbum) {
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

extension UtilityExtension$Query$photoAlbum on Query$photoAlbum {
  CopyWith$Query$photoAlbum<Query$photoAlbum> get copyWith =>
      CopyWith$Query$photoAlbum(this, (i) => i);
}

abstract class CopyWith$Query$photoAlbum<TRes> {
  factory CopyWith$Query$photoAlbum(
    Query$photoAlbum instance,
    TRes Function(Query$photoAlbum) then,
  ) = _CopyWithImpl$Query$photoAlbum;

  factory CopyWith$Query$photoAlbum.stub(TRes res) =
      _CopyWithStubImpl$Query$photoAlbum;

  TRes call({Fragment$fragmentPhotoAlbum? photoAlbum, String? $__typename});
  CopyWith$Fragment$fragmentPhotoAlbum<TRes> get photoAlbum;
}

class _CopyWithImpl$Query$photoAlbum<TRes>
    implements CopyWith$Query$photoAlbum<TRes> {
  _CopyWithImpl$Query$photoAlbum(this._instance, this._then);

  final Query$photoAlbum _instance;

  final TRes Function(Query$photoAlbum) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? photoAlbum = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$photoAlbum(
      photoAlbum: photoAlbum == _undefined
          ? _instance.photoAlbum
          : (photoAlbum as Fragment$fragmentPhotoAlbum?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Fragment$fragmentPhotoAlbum<TRes> get photoAlbum {
    final local$photoAlbum = _instance.photoAlbum;
    return local$photoAlbum == null
        ? CopyWith$Fragment$fragmentPhotoAlbum.stub(_then(_instance))
        : CopyWith$Fragment$fragmentPhotoAlbum(
            local$photoAlbum,
            (e) => call(photoAlbum: e),
          );
  }
}

class _CopyWithStubImpl$Query$photoAlbum<TRes>
    implements CopyWith$Query$photoAlbum<TRes> {
  _CopyWithStubImpl$Query$photoAlbum(this._res);

  TRes _res;

  call({Fragment$fragmentPhotoAlbum? photoAlbum, String? $__typename}) => _res;

  CopyWith$Fragment$fragmentPhotoAlbum<TRes> get photoAlbum =>
      CopyWith$Fragment$fragmentPhotoAlbum.stub(_res);
}

const documentNodeQueryphotoAlbum = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'photoAlbum'),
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
            name: NameNode(value: 'photoAlbum'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'id'),
                value: VariableNode(name: NameNode(value: 'id')),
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

class Variables$Query$photoPlaces {
  factory Variables$Query$photoPlaces({Input$PhotoFilterInput? filter}) =>
      Variables$Query$photoPlaces._({if (filter != null) r'filter': filter});

  Variables$Query$photoPlaces._(this._$data);

  factory Variables$Query$photoPlaces.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('filter')) {
      final l$filter = data['filter'];
      result$data['filter'] = l$filter == null
          ? null
          : Input$PhotoFilterInput.fromJson((l$filter as Map<String, dynamic>));
    }
    return Variables$Query$photoPlaces._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$PhotoFilterInput? get filter =>
      (_$data['filter'] as Input$PhotoFilterInput?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('filter')) {
      final l$filter = filter;
      result$data['filter'] = l$filter?.toJson();
    }
    return result$data;
  }

  CopyWith$Variables$Query$photoPlaces<Variables$Query$photoPlaces>
  get copyWith => CopyWith$Variables$Query$photoPlaces(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$photoPlaces ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$filter = filter;
    final lOther$filter = other.filter;
    if (_$data.containsKey('filter') != other._$data.containsKey('filter')) {
      return false;
    }
    if (l$filter != lOther$filter) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$filter = filter;
    return Object.hashAll([_$data.containsKey('filter') ? l$filter : const {}]);
  }
}

abstract class CopyWith$Variables$Query$photoPlaces<TRes> {
  factory CopyWith$Variables$Query$photoPlaces(
    Variables$Query$photoPlaces instance,
    TRes Function(Variables$Query$photoPlaces) then,
  ) = _CopyWithImpl$Variables$Query$photoPlaces;

  factory CopyWith$Variables$Query$photoPlaces.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$photoPlaces;

  TRes call({Input$PhotoFilterInput? filter});
}

class _CopyWithImpl$Variables$Query$photoPlaces<TRes>
    implements CopyWith$Variables$Query$photoPlaces<TRes> {
  _CopyWithImpl$Variables$Query$photoPlaces(this._instance, this._then);

  final Variables$Query$photoPlaces _instance;

  final TRes Function(Variables$Query$photoPlaces) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? filter = _undefined}) => _then(
    Variables$Query$photoPlaces._({
      ..._instance._$data,
      if (filter != _undefined) 'filter': (filter as Input$PhotoFilterInput?),
    }),
  );
}

class _CopyWithStubImpl$Variables$Query$photoPlaces<TRes>
    implements CopyWith$Variables$Query$photoPlaces<TRes> {
  _CopyWithStubImpl$Variables$Query$photoPlaces(this._res);

  TRes _res;

  call({Input$PhotoFilterInput? filter}) => _res;
}

class Query$photoPlaces {
  Query$photoPlaces({required this.photoPlaces, this.$__typename = 'Query'});

  factory Query$photoPlaces.fromJson(Map<String, dynamic> json) {
    final l$photoPlaces = json['photoPlaces'];
    final l$$__typename = json['__typename'];
    return Query$photoPlaces(
      photoPlaces: (l$photoPlaces as List<dynamic>)
          .map(
            (e) => Query$photoPlaces$photoPlaces.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Query$photoPlaces$photoPlaces> photoPlaces;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$photoPlaces = photoPlaces;
    _resultData['photoPlaces'] = l$photoPlaces.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$photoPlaces = photoPlaces;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$photoPlaces.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$photoPlaces || runtimeType != other.runtimeType) {
      return false;
    }
    final l$photoPlaces = photoPlaces;
    final lOther$photoPlaces = other.photoPlaces;
    if (l$photoPlaces.length != lOther$photoPlaces.length) {
      return false;
    }
    for (int i = 0; i < l$photoPlaces.length; i++) {
      final l$photoPlaces$entry = l$photoPlaces[i];
      final lOther$photoPlaces$entry = lOther$photoPlaces[i];
      if (l$photoPlaces$entry != lOther$photoPlaces$entry) {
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

extension UtilityExtension$Query$photoPlaces on Query$photoPlaces {
  CopyWith$Query$photoPlaces<Query$photoPlaces> get copyWith =>
      CopyWith$Query$photoPlaces(this, (i) => i);
}

abstract class CopyWith$Query$photoPlaces<TRes> {
  factory CopyWith$Query$photoPlaces(
    Query$photoPlaces instance,
    TRes Function(Query$photoPlaces) then,
  ) = _CopyWithImpl$Query$photoPlaces;

  factory CopyWith$Query$photoPlaces.stub(TRes res) =
      _CopyWithStubImpl$Query$photoPlaces;

  TRes call({
    List<Query$photoPlaces$photoPlaces>? photoPlaces,
    String? $__typename,
  });
  TRes photoPlaces(
    Iterable<Query$photoPlaces$photoPlaces> Function(
      Iterable<
        CopyWith$Query$photoPlaces$photoPlaces<Query$photoPlaces$photoPlaces>
      >,
    )
    _fn,
  );
}

class _CopyWithImpl$Query$photoPlaces<TRes>
    implements CopyWith$Query$photoPlaces<TRes> {
  _CopyWithImpl$Query$photoPlaces(this._instance, this._then);

  final Query$photoPlaces _instance;

  final TRes Function(Query$photoPlaces) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? photoPlaces = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$photoPlaces(
      photoPlaces: photoPlaces == _undefined || photoPlaces == null
          ? _instance.photoPlaces
          : (photoPlaces as List<Query$photoPlaces$photoPlaces>),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes photoPlaces(
    Iterable<Query$photoPlaces$photoPlaces> Function(
      Iterable<
        CopyWith$Query$photoPlaces$photoPlaces<Query$photoPlaces$photoPlaces>
      >,
    )
    _fn,
  ) => call(
    photoPlaces: _fn(
      _instance.photoPlaces.map(
        (e) => CopyWith$Query$photoPlaces$photoPlaces(e, (i) => i),
      ),
    ).toList(),
  );
}

class _CopyWithStubImpl$Query$photoPlaces<TRes>
    implements CopyWith$Query$photoPlaces<TRes> {
  _CopyWithStubImpl$Query$photoPlaces(this._res);

  TRes _res;

  call({
    List<Query$photoPlaces$photoPlaces>? photoPlaces,
    String? $__typename,
  }) => _res;

  photoPlaces(_fn) => _res;
}

const documentNodeQueryphotoPlaces = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'photoPlaces'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'filter')),
          type: NamedTypeNode(
            name: NameNode(value: 'PhotoFilterInput'),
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
            name: NameNode(value: 'photoPlaces'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'filter'),
                value: VariableNode(name: NameNode(value: 'filter')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'count'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'place'),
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
                        name: NameNode(value: 'state'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'country'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'countryCode'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'latitude'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'longitude'),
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
    fragmentDefinitionfragmentPhoto,
  ],
);

class Query$photoPlaces$photoPlaces {
  Query$photoPlaces$photoPlaces({
    required this.count,
    required this.place,
    this.cover,
    this.$__typename = 'PhotoPlaceCount',
  });

  factory Query$photoPlaces$photoPlaces.fromJson(Map<String, dynamic> json) {
    final l$count = json['count'];
    final l$place = json['place'];
    final l$cover = json['cover'];
    final l$$__typename = json['__typename'];
    return Query$photoPlaces$photoPlaces(
      count: (l$count as int),
      place: Query$photoPlaces$photoPlaces$place.fromJson(
        (l$place as Map<String, dynamic>),
      ),
      cover: l$cover == null
          ? null
          : Fragment$fragmentPhoto.fromJson((l$cover as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final int count;

  final Query$photoPlaces$photoPlaces$place place;

  final Fragment$fragmentPhoto? cover;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$count = count;
    _resultData['count'] = l$count;
    final l$place = place;
    _resultData['place'] = l$place.toJson();
    final l$cover = cover;
    _resultData['cover'] = l$cover?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$count = count;
    final l$place = place;
    final l$cover = cover;
    final l$$__typename = $__typename;
    return Object.hashAll([l$count, l$place, l$cover, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$photoPlaces$photoPlaces ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$count = count;
    final lOther$count = other.count;
    if (l$count != lOther$count) {
      return false;
    }
    final l$place = place;
    final lOther$place = other.place;
    if (l$place != lOther$place) {
      return false;
    }
    final l$cover = cover;
    final lOther$cover = other.cover;
    if (l$cover != lOther$cover) {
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

extension UtilityExtension$Query$photoPlaces$photoPlaces
    on Query$photoPlaces$photoPlaces {
  CopyWith$Query$photoPlaces$photoPlaces<Query$photoPlaces$photoPlaces>
  get copyWith => CopyWith$Query$photoPlaces$photoPlaces(this, (i) => i);
}

abstract class CopyWith$Query$photoPlaces$photoPlaces<TRes> {
  factory CopyWith$Query$photoPlaces$photoPlaces(
    Query$photoPlaces$photoPlaces instance,
    TRes Function(Query$photoPlaces$photoPlaces) then,
  ) = _CopyWithImpl$Query$photoPlaces$photoPlaces;

  factory CopyWith$Query$photoPlaces$photoPlaces.stub(TRes res) =
      _CopyWithStubImpl$Query$photoPlaces$photoPlaces;

  TRes call({
    int? count,
    Query$photoPlaces$photoPlaces$place? place,
    Fragment$fragmentPhoto? cover,
    String? $__typename,
  });
  CopyWith$Query$photoPlaces$photoPlaces$place<TRes> get place;
  CopyWith$Fragment$fragmentPhoto<TRes> get cover;
}

class _CopyWithImpl$Query$photoPlaces$photoPlaces<TRes>
    implements CopyWith$Query$photoPlaces$photoPlaces<TRes> {
  _CopyWithImpl$Query$photoPlaces$photoPlaces(this._instance, this._then);

  final Query$photoPlaces$photoPlaces _instance;

  final TRes Function(Query$photoPlaces$photoPlaces) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? count = _undefined,
    Object? place = _undefined,
    Object? cover = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$photoPlaces$photoPlaces(
      count: count == _undefined || count == null
          ? _instance.count
          : (count as int),
      place: place == _undefined || place == null
          ? _instance.place
          : (place as Query$photoPlaces$photoPlaces$place),
      cover: cover == _undefined
          ? _instance.cover
          : (cover as Fragment$fragmentPhoto?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Query$photoPlaces$photoPlaces$place<TRes> get place {
    final local$place = _instance.place;
    return CopyWith$Query$photoPlaces$photoPlaces$place(
      local$place,
      (e) => call(place: e),
    );
  }

  CopyWith$Fragment$fragmentPhoto<TRes> get cover {
    final local$cover = _instance.cover;
    return local$cover == null
        ? CopyWith$Fragment$fragmentPhoto.stub(_then(_instance))
        : CopyWith$Fragment$fragmentPhoto(local$cover, (e) => call(cover: e));
  }
}

class _CopyWithStubImpl$Query$photoPlaces$photoPlaces<TRes>
    implements CopyWith$Query$photoPlaces$photoPlaces<TRes> {
  _CopyWithStubImpl$Query$photoPlaces$photoPlaces(this._res);

  TRes _res;

  call({
    int? count,
    Query$photoPlaces$photoPlaces$place? place,
    Fragment$fragmentPhoto? cover,
    String? $__typename,
  }) => _res;

  CopyWith$Query$photoPlaces$photoPlaces$place<TRes> get place =>
      CopyWith$Query$photoPlaces$photoPlaces$place.stub(_res);

  CopyWith$Fragment$fragmentPhoto<TRes> get cover =>
      CopyWith$Fragment$fragmentPhoto.stub(_res);
}

class Query$photoPlaces$photoPlaces$place {
  Query$photoPlaces$photoPlaces$place({
    required this.id,
    required this.name,
    this.state,
    this.country,
    this.countryCode,
    required this.latitude,
    required this.longitude,
    this.$__typename = 'PhotoPlace',
  });

  factory Query$photoPlaces$photoPlaces$place.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$name = json['name'];
    final l$state = json['state'];
    final l$country = json['country'];
    final l$countryCode = json['countryCode'];
    final l$latitude = json['latitude'];
    final l$longitude = json['longitude'];
    final l$$__typename = json['__typename'];
    return Query$photoPlaces$photoPlaces$place(
      id: (l$id as String),
      name: (l$name as String),
      state: (l$state as String?),
      country: (l$country as String?),
      countryCode: (l$countryCode as String?),
      latitude: (l$latitude as num).toDouble(),
      longitude: (l$longitude as num).toDouble(),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String name;

  final String? state;

  final String? country;

  final String? countryCode;

  final double latitude;

  final double longitude;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$name = name;
    _resultData['name'] = l$name;
    final l$state = state;
    _resultData['state'] = l$state;
    final l$country = country;
    _resultData['country'] = l$country;
    final l$countryCode = countryCode;
    _resultData['countryCode'] = l$countryCode;
    final l$latitude = latitude;
    _resultData['latitude'] = l$latitude;
    final l$longitude = longitude;
    _resultData['longitude'] = l$longitude;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$name = name;
    final l$state = state;
    final l$country = country;
    final l$countryCode = countryCode;
    final l$latitude = latitude;
    final l$longitude = longitude;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$name,
      l$state,
      l$country,
      l$countryCode,
      l$latitude,
      l$longitude,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$photoPlaces$photoPlaces$place ||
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
    final l$state = state;
    final lOther$state = other.state;
    if (l$state != lOther$state) {
      return false;
    }
    final l$country = country;
    final lOther$country = other.country;
    if (l$country != lOther$country) {
      return false;
    }
    final l$countryCode = countryCode;
    final lOther$countryCode = other.countryCode;
    if (l$countryCode != lOther$countryCode) {
      return false;
    }
    final l$latitude = latitude;
    final lOther$latitude = other.latitude;
    if (l$latitude != lOther$latitude) {
      return false;
    }
    final l$longitude = longitude;
    final lOther$longitude = other.longitude;
    if (l$longitude != lOther$longitude) {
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

extension UtilityExtension$Query$photoPlaces$photoPlaces$place
    on Query$photoPlaces$photoPlaces$place {
  CopyWith$Query$photoPlaces$photoPlaces$place<
    Query$photoPlaces$photoPlaces$place
  >
  get copyWith => CopyWith$Query$photoPlaces$photoPlaces$place(this, (i) => i);
}

abstract class CopyWith$Query$photoPlaces$photoPlaces$place<TRes> {
  factory CopyWith$Query$photoPlaces$photoPlaces$place(
    Query$photoPlaces$photoPlaces$place instance,
    TRes Function(Query$photoPlaces$photoPlaces$place) then,
  ) = _CopyWithImpl$Query$photoPlaces$photoPlaces$place;

  factory CopyWith$Query$photoPlaces$photoPlaces$place.stub(TRes res) =
      _CopyWithStubImpl$Query$photoPlaces$photoPlaces$place;

  TRes call({
    String? id,
    String? name,
    String? state,
    String? country,
    String? countryCode,
    double? latitude,
    double? longitude,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$photoPlaces$photoPlaces$place<TRes>
    implements CopyWith$Query$photoPlaces$photoPlaces$place<TRes> {
  _CopyWithImpl$Query$photoPlaces$photoPlaces$place(this._instance, this._then);

  final Query$photoPlaces$photoPlaces$place _instance;

  final TRes Function(Query$photoPlaces$photoPlaces$place) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? name = _undefined,
    Object? state = _undefined,
    Object? country = _undefined,
    Object? countryCode = _undefined,
    Object? latitude = _undefined,
    Object? longitude = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$photoPlaces$photoPlaces$place(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      name: name == _undefined || name == null
          ? _instance.name
          : (name as String),
      state: state == _undefined ? _instance.state : (state as String?),
      country: country == _undefined ? _instance.country : (country as String?),
      countryCode: countryCode == _undefined
          ? _instance.countryCode
          : (countryCode as String?),
      latitude: latitude == _undefined || latitude == null
          ? _instance.latitude
          : (latitude as double),
      longitude: longitude == _undefined || longitude == null
          ? _instance.longitude
          : (longitude as double),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$photoPlaces$photoPlaces$place<TRes>
    implements CopyWith$Query$photoPlaces$photoPlaces$place<TRes> {
  _CopyWithStubImpl$Query$photoPlaces$photoPlaces$place(this._res);

  TRes _res;

  call({
    String? id,
    String? name,
    String? state,
    String? country,
    String? countryCode,
    double? latitude,
    double? longitude,
    String? $__typename,
  }) => _res;
}

class Variables$Query$photoMapClusters {
  factory Variables$Query$photoMapClusters({
    Input$PhotoFilterInput? filter,
    required int zoom,
  }) => Variables$Query$photoMapClusters._({
    if (filter != null) r'filter': filter,
    r'zoom': zoom,
  });

  Variables$Query$photoMapClusters._(this._$data);

  factory Variables$Query$photoMapClusters.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('filter')) {
      final l$filter = data['filter'];
      result$data['filter'] = l$filter == null
          ? null
          : Input$PhotoFilterInput.fromJson((l$filter as Map<String, dynamic>));
    }
    final l$zoom = data['zoom'];
    result$data['zoom'] = (l$zoom as int);
    return Variables$Query$photoMapClusters._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$PhotoFilterInput? get filter =>
      (_$data['filter'] as Input$PhotoFilterInput?);

  int get zoom => (_$data['zoom'] as int);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('filter')) {
      final l$filter = filter;
      result$data['filter'] = l$filter?.toJson();
    }
    final l$zoom = zoom;
    result$data['zoom'] = l$zoom;
    return result$data;
  }

  CopyWith$Variables$Query$photoMapClusters<Variables$Query$photoMapClusters>
  get copyWith => CopyWith$Variables$Query$photoMapClusters(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$photoMapClusters ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$filter = filter;
    final lOther$filter = other.filter;
    if (_$data.containsKey('filter') != other._$data.containsKey('filter')) {
      return false;
    }
    if (l$filter != lOther$filter) {
      return false;
    }
    final l$zoom = zoom;
    final lOther$zoom = other.zoom;
    if (l$zoom != lOther$zoom) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$filter = filter;
    final l$zoom = zoom;
    return Object.hashAll([
      _$data.containsKey('filter') ? l$filter : const {},
      l$zoom,
    ]);
  }
}

abstract class CopyWith$Variables$Query$photoMapClusters<TRes> {
  factory CopyWith$Variables$Query$photoMapClusters(
    Variables$Query$photoMapClusters instance,
    TRes Function(Variables$Query$photoMapClusters) then,
  ) = _CopyWithImpl$Variables$Query$photoMapClusters;

  factory CopyWith$Variables$Query$photoMapClusters.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$photoMapClusters;

  TRes call({Input$PhotoFilterInput? filter, int? zoom});
}

class _CopyWithImpl$Variables$Query$photoMapClusters<TRes>
    implements CopyWith$Variables$Query$photoMapClusters<TRes> {
  _CopyWithImpl$Variables$Query$photoMapClusters(this._instance, this._then);

  final Variables$Query$photoMapClusters _instance;

  final TRes Function(Variables$Query$photoMapClusters) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? filter = _undefined, Object? zoom = _undefined}) => _then(
    Variables$Query$photoMapClusters._({
      ..._instance._$data,
      if (filter != _undefined) 'filter': (filter as Input$PhotoFilterInput?),
      if (zoom != _undefined && zoom != null) 'zoom': (zoom as int),
    }),
  );
}

class _CopyWithStubImpl$Variables$Query$photoMapClusters<TRes>
    implements CopyWith$Variables$Query$photoMapClusters<TRes> {
  _CopyWithStubImpl$Variables$Query$photoMapClusters(this._res);

  TRes _res;

  call({Input$PhotoFilterInput? filter, int? zoom}) => _res;
}

class Query$photoMapClusters {
  Query$photoMapClusters({
    required this.photoMapClusters,
    this.$__typename = 'Query',
  });

  factory Query$photoMapClusters.fromJson(Map<String, dynamic> json) {
    final l$photoMapClusters = json['photoMapClusters'];
    final l$$__typename = json['__typename'];
    return Query$photoMapClusters(
      photoMapClusters: (l$photoMapClusters as List<dynamic>)
          .map(
            (e) => Query$photoMapClusters$photoMapClusters.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Query$photoMapClusters$photoMapClusters> photoMapClusters;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$photoMapClusters = photoMapClusters;
    _resultData['photoMapClusters'] = l$photoMapClusters
        .map((e) => e.toJson())
        .toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$photoMapClusters = photoMapClusters;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$photoMapClusters.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$photoMapClusters || runtimeType != other.runtimeType) {
      return false;
    }
    final l$photoMapClusters = photoMapClusters;
    final lOther$photoMapClusters = other.photoMapClusters;
    if (l$photoMapClusters.length != lOther$photoMapClusters.length) {
      return false;
    }
    for (int i = 0; i < l$photoMapClusters.length; i++) {
      final l$photoMapClusters$entry = l$photoMapClusters[i];
      final lOther$photoMapClusters$entry = lOther$photoMapClusters[i];
      if (l$photoMapClusters$entry != lOther$photoMapClusters$entry) {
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

extension UtilityExtension$Query$photoMapClusters on Query$photoMapClusters {
  CopyWith$Query$photoMapClusters<Query$photoMapClusters> get copyWith =>
      CopyWith$Query$photoMapClusters(this, (i) => i);
}

abstract class CopyWith$Query$photoMapClusters<TRes> {
  factory CopyWith$Query$photoMapClusters(
    Query$photoMapClusters instance,
    TRes Function(Query$photoMapClusters) then,
  ) = _CopyWithImpl$Query$photoMapClusters;

  factory CopyWith$Query$photoMapClusters.stub(TRes res) =
      _CopyWithStubImpl$Query$photoMapClusters;

  TRes call({
    List<Query$photoMapClusters$photoMapClusters>? photoMapClusters,
    String? $__typename,
  });
  TRes photoMapClusters(
    Iterable<Query$photoMapClusters$photoMapClusters> Function(
      Iterable<
        CopyWith$Query$photoMapClusters$photoMapClusters<
          Query$photoMapClusters$photoMapClusters
        >
      >,
    )
    _fn,
  );
}

class _CopyWithImpl$Query$photoMapClusters<TRes>
    implements CopyWith$Query$photoMapClusters<TRes> {
  _CopyWithImpl$Query$photoMapClusters(this._instance, this._then);

  final Query$photoMapClusters _instance;

  final TRes Function(Query$photoMapClusters) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? photoMapClusters = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$photoMapClusters(
      photoMapClusters:
          photoMapClusters == _undefined || photoMapClusters == null
          ? _instance.photoMapClusters
          : (photoMapClusters as List<Query$photoMapClusters$photoMapClusters>),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes photoMapClusters(
    Iterable<Query$photoMapClusters$photoMapClusters> Function(
      Iterable<
        CopyWith$Query$photoMapClusters$photoMapClusters<
          Query$photoMapClusters$photoMapClusters
        >
      >,
    )
    _fn,
  ) => call(
    photoMapClusters: _fn(
      _instance.photoMapClusters.map(
        (e) => CopyWith$Query$photoMapClusters$photoMapClusters(e, (i) => i),
      ),
    ).toList(),
  );
}

class _CopyWithStubImpl$Query$photoMapClusters<TRes>
    implements CopyWith$Query$photoMapClusters<TRes> {
  _CopyWithStubImpl$Query$photoMapClusters(this._res);

  TRes _res;

  call({
    List<Query$photoMapClusters$photoMapClusters>? photoMapClusters,
    String? $__typename,
  }) => _res;

  photoMapClusters(_fn) => _res;
}

const documentNodeQueryphotoMapClusters = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'photoMapClusters'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'filter')),
          type: NamedTypeNode(
            name: NameNode(value: 'PhotoFilterInput'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'zoom')),
          type: NamedTypeNode(name: NameNode(value: 'Int'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'photoMapClusters'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'filter'),
                value: VariableNode(name: NameNode(value: 'filter')),
              ),
              ArgumentNode(
                name: NameNode(value: 'zoom'),
                value: VariableNode(name: NameNode(value: 'zoom')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'latitude'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'longitude'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'count'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'sample'),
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
    fragmentDefinitionfragmentPhoto,
  ],
);

class Query$photoMapClusters$photoMapClusters {
  Query$photoMapClusters$photoMapClusters({
    required this.latitude,
    required this.longitude,
    required this.count,
    this.sample,
    this.$__typename = 'PhotoCluster',
  });

  factory Query$photoMapClusters$photoMapClusters.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$latitude = json['latitude'];
    final l$longitude = json['longitude'];
    final l$count = json['count'];
    final l$sample = json['sample'];
    final l$$__typename = json['__typename'];
    return Query$photoMapClusters$photoMapClusters(
      latitude: (l$latitude as num).toDouble(),
      longitude: (l$longitude as num).toDouble(),
      count: (l$count as int),
      sample: l$sample == null
          ? null
          : Fragment$fragmentPhoto.fromJson((l$sample as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final double latitude;

  final double longitude;

  final int count;

  final Fragment$fragmentPhoto? sample;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$latitude = latitude;
    _resultData['latitude'] = l$latitude;
    final l$longitude = longitude;
    _resultData['longitude'] = l$longitude;
    final l$count = count;
    _resultData['count'] = l$count;
    final l$sample = sample;
    _resultData['sample'] = l$sample?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$latitude = latitude;
    final l$longitude = longitude;
    final l$count = count;
    final l$sample = sample;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$latitude,
      l$longitude,
      l$count,
      l$sample,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$photoMapClusters$photoMapClusters ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$latitude = latitude;
    final lOther$latitude = other.latitude;
    if (l$latitude != lOther$latitude) {
      return false;
    }
    final l$longitude = longitude;
    final lOther$longitude = other.longitude;
    if (l$longitude != lOther$longitude) {
      return false;
    }
    final l$count = count;
    final lOther$count = other.count;
    if (l$count != lOther$count) {
      return false;
    }
    final l$sample = sample;
    final lOther$sample = other.sample;
    if (l$sample != lOther$sample) {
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

extension UtilityExtension$Query$photoMapClusters$photoMapClusters
    on Query$photoMapClusters$photoMapClusters {
  CopyWith$Query$photoMapClusters$photoMapClusters<
    Query$photoMapClusters$photoMapClusters
  >
  get copyWith =>
      CopyWith$Query$photoMapClusters$photoMapClusters(this, (i) => i);
}

abstract class CopyWith$Query$photoMapClusters$photoMapClusters<TRes> {
  factory CopyWith$Query$photoMapClusters$photoMapClusters(
    Query$photoMapClusters$photoMapClusters instance,
    TRes Function(Query$photoMapClusters$photoMapClusters) then,
  ) = _CopyWithImpl$Query$photoMapClusters$photoMapClusters;

  factory CopyWith$Query$photoMapClusters$photoMapClusters.stub(TRes res) =
      _CopyWithStubImpl$Query$photoMapClusters$photoMapClusters;

  TRes call({
    double? latitude,
    double? longitude,
    int? count,
    Fragment$fragmentPhoto? sample,
    String? $__typename,
  });
  CopyWith$Fragment$fragmentPhoto<TRes> get sample;
}

class _CopyWithImpl$Query$photoMapClusters$photoMapClusters<TRes>
    implements CopyWith$Query$photoMapClusters$photoMapClusters<TRes> {
  _CopyWithImpl$Query$photoMapClusters$photoMapClusters(
    this._instance,
    this._then,
  );

  final Query$photoMapClusters$photoMapClusters _instance;

  final TRes Function(Query$photoMapClusters$photoMapClusters) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? latitude = _undefined,
    Object? longitude = _undefined,
    Object? count = _undefined,
    Object? sample = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$photoMapClusters$photoMapClusters(
      latitude: latitude == _undefined || latitude == null
          ? _instance.latitude
          : (latitude as double),
      longitude: longitude == _undefined || longitude == null
          ? _instance.longitude
          : (longitude as double),
      count: count == _undefined || count == null
          ? _instance.count
          : (count as int),
      sample: sample == _undefined
          ? _instance.sample
          : (sample as Fragment$fragmentPhoto?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Fragment$fragmentPhoto<TRes> get sample {
    final local$sample = _instance.sample;
    return local$sample == null
        ? CopyWith$Fragment$fragmentPhoto.stub(_then(_instance))
        : CopyWith$Fragment$fragmentPhoto(local$sample, (e) => call(sample: e));
  }
}

class _CopyWithStubImpl$Query$photoMapClusters$photoMapClusters<TRes>
    implements CopyWith$Query$photoMapClusters$photoMapClusters<TRes> {
  _CopyWithStubImpl$Query$photoMapClusters$photoMapClusters(this._res);

  TRes _res;

  call({
    double? latitude,
    double? longitude,
    int? count,
    Fragment$fragmentPhoto? sample,
    String? $__typename,
  }) => _res;

  CopyWith$Fragment$fragmentPhoto<TRes> get sample =>
      CopyWith$Fragment$fragmentPhoto.stub(_res);
}

class Query$photoRoots {
  Query$photoRoots({required this.photoRoots, this.$__typename = 'Query'});

  factory Query$photoRoots.fromJson(Map<String, dynamic> json) {
    final l$photoRoots = json['photoRoots'];
    final l$$__typename = json['__typename'];
    return Query$photoRoots(
      photoRoots: (l$photoRoots as List<dynamic>)
          .map(
            (e) => Query$photoRoots$photoRoots.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Query$photoRoots$photoRoots> photoRoots;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$photoRoots = photoRoots;
    _resultData['photoRoots'] = l$photoRoots.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$photoRoots = photoRoots;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$photoRoots.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$photoRoots || runtimeType != other.runtimeType) {
      return false;
    }
    final l$photoRoots = photoRoots;
    final lOther$photoRoots = other.photoRoots;
    if (l$photoRoots.length != lOther$photoRoots.length) {
      return false;
    }
    for (int i = 0; i < l$photoRoots.length; i++) {
      final l$photoRoots$entry = l$photoRoots[i];
      final lOther$photoRoots$entry = lOther$photoRoots[i];
      if (l$photoRoots$entry != lOther$photoRoots$entry) {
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

extension UtilityExtension$Query$photoRoots on Query$photoRoots {
  CopyWith$Query$photoRoots<Query$photoRoots> get copyWith =>
      CopyWith$Query$photoRoots(this, (i) => i);
}

abstract class CopyWith$Query$photoRoots<TRes> {
  factory CopyWith$Query$photoRoots(
    Query$photoRoots instance,
    TRes Function(Query$photoRoots) then,
  ) = _CopyWithImpl$Query$photoRoots;

  factory CopyWith$Query$photoRoots.stub(TRes res) =
      _CopyWithStubImpl$Query$photoRoots;

  TRes call({
    List<Query$photoRoots$photoRoots>? photoRoots,
    String? $__typename,
  });
  TRes photoRoots(
    Iterable<Query$photoRoots$photoRoots> Function(
      Iterable<
        CopyWith$Query$photoRoots$photoRoots<Query$photoRoots$photoRoots>
      >,
    )
    _fn,
  );
}

class _CopyWithImpl$Query$photoRoots<TRes>
    implements CopyWith$Query$photoRoots<TRes> {
  _CopyWithImpl$Query$photoRoots(this._instance, this._then);

  final Query$photoRoots _instance;

  final TRes Function(Query$photoRoots) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? photoRoots = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$photoRoots(
      photoRoots: photoRoots == _undefined || photoRoots == null
          ? _instance.photoRoots
          : (photoRoots as List<Query$photoRoots$photoRoots>),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes photoRoots(
    Iterable<Query$photoRoots$photoRoots> Function(
      Iterable<
        CopyWith$Query$photoRoots$photoRoots<Query$photoRoots$photoRoots>
      >,
    )
    _fn,
  ) => call(
    photoRoots: _fn(
      _instance.photoRoots.map(
        (e) => CopyWith$Query$photoRoots$photoRoots(e, (i) => i),
      ),
    ).toList(),
  );
}

class _CopyWithStubImpl$Query$photoRoots<TRes>
    implements CopyWith$Query$photoRoots<TRes> {
  _CopyWithStubImpl$Query$photoRoots(this._res);

  TRes _res;

  call({List<Query$photoRoots$photoRoots>? photoRoots, String? $__typename}) =>
      _res;

  photoRoots(_fn) => _res;
}

const documentNodeQueryphotoRoots = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'photoRoots'),
      variableDefinitions: [],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'photoRoots'),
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

class Query$photoRoots$photoRoots {
  Query$photoRoots$photoRoots({
    required this.id,
    required this.name,
    required this.visibleToAll,
    this.albumName,
    required this.photoCount,
    this.owner,
    required this.directory,
    this.$__typename = 'PhotoRoot',
  });

  factory Query$photoRoots$photoRoots.fromJson(Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$name = json['name'];
    final l$visibleToAll = json['visibleToAll'];
    final l$albumName = json['albumName'];
    final l$photoCount = json['photoCount'];
    final l$owner = json['owner'];
    final l$directory = json['directory'];
    final l$$__typename = json['__typename'];
    return Query$photoRoots$photoRoots(
      id: (l$id as String),
      name: (l$name as String),
      visibleToAll: (l$visibleToAll as bool),
      albumName: (l$albumName as String?),
      photoCount: (l$photoCount as int),
      owner: l$owner == null
          ? null
          : Query$photoRoots$photoRoots$owner.fromJson(
              (l$owner as Map<String, dynamic>),
            ),
      directory: Query$photoRoots$photoRoots$directory.fromJson(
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

  final Query$photoRoots$photoRoots$owner? owner;

  final Query$photoRoots$photoRoots$directory directory;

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
    if (other is! Query$photoRoots$photoRoots ||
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

extension UtilityExtension$Query$photoRoots$photoRoots
    on Query$photoRoots$photoRoots {
  CopyWith$Query$photoRoots$photoRoots<Query$photoRoots$photoRoots>
  get copyWith => CopyWith$Query$photoRoots$photoRoots(this, (i) => i);
}

abstract class CopyWith$Query$photoRoots$photoRoots<TRes> {
  factory CopyWith$Query$photoRoots$photoRoots(
    Query$photoRoots$photoRoots instance,
    TRes Function(Query$photoRoots$photoRoots) then,
  ) = _CopyWithImpl$Query$photoRoots$photoRoots;

  factory CopyWith$Query$photoRoots$photoRoots.stub(TRes res) =
      _CopyWithStubImpl$Query$photoRoots$photoRoots;

  TRes call({
    String? id,
    String? name,
    bool? visibleToAll,
    String? albumName,
    int? photoCount,
    Query$photoRoots$photoRoots$owner? owner,
    Query$photoRoots$photoRoots$directory? directory,
    String? $__typename,
  });
  CopyWith$Query$photoRoots$photoRoots$owner<TRes> get owner;
  CopyWith$Query$photoRoots$photoRoots$directory<TRes> get directory;
}

class _CopyWithImpl$Query$photoRoots$photoRoots<TRes>
    implements CopyWith$Query$photoRoots$photoRoots<TRes> {
  _CopyWithImpl$Query$photoRoots$photoRoots(this._instance, this._then);

  final Query$photoRoots$photoRoots _instance;

  final TRes Function(Query$photoRoots$photoRoots) _then;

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
    Query$photoRoots$photoRoots(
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
          : (owner as Query$photoRoots$photoRoots$owner?),
      directory: directory == _undefined || directory == null
          ? _instance.directory
          : (directory as Query$photoRoots$photoRoots$directory),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Query$photoRoots$photoRoots$owner<TRes> get owner {
    final local$owner = _instance.owner;
    return local$owner == null
        ? CopyWith$Query$photoRoots$photoRoots$owner.stub(_then(_instance))
        : CopyWith$Query$photoRoots$photoRoots$owner(
            local$owner,
            (e) => call(owner: e),
          );
  }

  CopyWith$Query$photoRoots$photoRoots$directory<TRes> get directory {
    final local$directory = _instance.directory;
    return CopyWith$Query$photoRoots$photoRoots$directory(
      local$directory,
      (e) => call(directory: e),
    );
  }
}

class _CopyWithStubImpl$Query$photoRoots$photoRoots<TRes>
    implements CopyWith$Query$photoRoots$photoRoots<TRes> {
  _CopyWithStubImpl$Query$photoRoots$photoRoots(this._res);

  TRes _res;

  call({
    String? id,
    String? name,
    bool? visibleToAll,
    String? albumName,
    int? photoCount,
    Query$photoRoots$photoRoots$owner? owner,
    Query$photoRoots$photoRoots$directory? directory,
    String? $__typename,
  }) => _res;

  CopyWith$Query$photoRoots$photoRoots$owner<TRes> get owner =>
      CopyWith$Query$photoRoots$photoRoots$owner.stub(_res);

  CopyWith$Query$photoRoots$photoRoots$directory<TRes> get directory =>
      CopyWith$Query$photoRoots$photoRoots$directory.stub(_res);
}

class Query$photoRoots$photoRoots$owner {
  Query$photoRoots$photoRoots$owner({
    required this.id,
    this.name,
    this.$__typename = 'ShareableUser',
  });

  factory Query$photoRoots$photoRoots$owner.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$name = json['name'];
    final l$$__typename = json['__typename'];
    return Query$photoRoots$photoRoots$owner(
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
    if (other is! Query$photoRoots$photoRoots$owner ||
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

extension UtilityExtension$Query$photoRoots$photoRoots$owner
    on Query$photoRoots$photoRoots$owner {
  CopyWith$Query$photoRoots$photoRoots$owner<Query$photoRoots$photoRoots$owner>
  get copyWith => CopyWith$Query$photoRoots$photoRoots$owner(this, (i) => i);
}

abstract class CopyWith$Query$photoRoots$photoRoots$owner<TRes> {
  factory CopyWith$Query$photoRoots$photoRoots$owner(
    Query$photoRoots$photoRoots$owner instance,
    TRes Function(Query$photoRoots$photoRoots$owner) then,
  ) = _CopyWithImpl$Query$photoRoots$photoRoots$owner;

  factory CopyWith$Query$photoRoots$photoRoots$owner.stub(TRes res) =
      _CopyWithStubImpl$Query$photoRoots$photoRoots$owner;

  TRes call({String? id, String? name, String? $__typename});
}

class _CopyWithImpl$Query$photoRoots$photoRoots$owner<TRes>
    implements CopyWith$Query$photoRoots$photoRoots$owner<TRes> {
  _CopyWithImpl$Query$photoRoots$photoRoots$owner(this._instance, this._then);

  final Query$photoRoots$photoRoots$owner _instance;

  final TRes Function(Query$photoRoots$photoRoots$owner) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? name = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$photoRoots$photoRoots$owner(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      name: name == _undefined ? _instance.name : (name as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$photoRoots$photoRoots$owner<TRes>
    implements CopyWith$Query$photoRoots$photoRoots$owner<TRes> {
  _CopyWithStubImpl$Query$photoRoots$photoRoots$owner(this._res);

  TRes _res;

  call({String? id, String? name, String? $__typename}) => _res;
}

class Query$photoRoots$photoRoots$directory {
  Query$photoRoots$photoRoots$directory({
    required this.id,
    required this.name,
    this.$__typename = 'Directory',
  });

  factory Query$photoRoots$photoRoots$directory.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$name = json['name'];
    final l$$__typename = json['__typename'];
    return Query$photoRoots$photoRoots$directory(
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
    if (other is! Query$photoRoots$photoRoots$directory ||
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

extension UtilityExtension$Query$photoRoots$photoRoots$directory
    on Query$photoRoots$photoRoots$directory {
  CopyWith$Query$photoRoots$photoRoots$directory<
    Query$photoRoots$photoRoots$directory
  >
  get copyWith =>
      CopyWith$Query$photoRoots$photoRoots$directory(this, (i) => i);
}

abstract class CopyWith$Query$photoRoots$photoRoots$directory<TRes> {
  factory CopyWith$Query$photoRoots$photoRoots$directory(
    Query$photoRoots$photoRoots$directory instance,
    TRes Function(Query$photoRoots$photoRoots$directory) then,
  ) = _CopyWithImpl$Query$photoRoots$photoRoots$directory;

  factory CopyWith$Query$photoRoots$photoRoots$directory.stub(TRes res) =
      _CopyWithStubImpl$Query$photoRoots$photoRoots$directory;

  TRes call({String? id, String? name, String? $__typename});
}

class _CopyWithImpl$Query$photoRoots$photoRoots$directory<TRes>
    implements CopyWith$Query$photoRoots$photoRoots$directory<TRes> {
  _CopyWithImpl$Query$photoRoots$photoRoots$directory(
    this._instance,
    this._then,
  );

  final Query$photoRoots$photoRoots$directory _instance;

  final TRes Function(Query$photoRoots$photoRoots$directory) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? name = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$photoRoots$photoRoots$directory(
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

class _CopyWithStubImpl$Query$photoRoots$photoRoots$directory<TRes>
    implements CopyWith$Query$photoRoots$photoRoots$directory<TRes> {
  _CopyWithStubImpl$Query$photoRoots$photoRoots$directory(this._res);

  TRes _res;

  call({String? id, String? name, String? $__typename}) => _res;
}
