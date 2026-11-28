import 'package:gql/ast.dart';

import 'schema.graphql.dart';

class Fragment$fragmentPhoto {
  Fragment$fragmentPhoto({
    required this.id,
    required this.kind,
    required this.takenAt,
    this.width,
    this.height,
    this.durationMs,
    this.blurHash,
    required this.favorite,
    required this.nodeUrl,
    this.mediaFileId,
    required this.hasPreview,
    required this.fileName,
    this.$__typename = 'Photo',
  });

  factory Fragment$fragmentPhoto.fromJson(Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$kind = json['kind'];
    final l$takenAt = json['takenAt'];
    final l$width = json['width'];
    final l$height = json['height'];
    final l$durationMs = json['durationMs'];
    final l$blurHash = json['blurHash'];
    final l$favorite = json['favorite'];
    final l$nodeUrl = json['nodeUrl'];
    final l$mediaFileId = json['mediaFileId'];
    final l$hasPreview = json['hasPreview'];
    final l$fileName = json['fileName'];
    final l$$__typename = json['__typename'];
    return Fragment$fragmentPhoto(
      id: (l$id as String),
      kind: fromJson$Enum$PhotoKind((l$kind as String)),
      takenAt: (l$takenAt as String),
      width: (l$width as int?),
      height: (l$height as int?),
      durationMs: (l$durationMs as num?)?.toDouble(),
      blurHash: (l$blurHash as String?),
      favorite: (l$favorite as bool),
      nodeUrl: (l$nodeUrl as String),
      mediaFileId: (l$mediaFileId as String?),
      hasPreview: (l$hasPreview as bool),
      fileName: (l$fileName as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final Enum$PhotoKind kind;

  final String takenAt;

  final int? width;

  final int? height;

  final double? durationMs;

  final String? blurHash;

  final bool favorite;

  final String nodeUrl;

  final String? mediaFileId;

  final bool hasPreview;

  final String fileName;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$kind = kind;
    _resultData['kind'] = toJson$Enum$PhotoKind(l$kind);
    final l$takenAt = takenAt;
    _resultData['takenAt'] = l$takenAt;
    final l$width = width;
    _resultData['width'] = l$width;
    final l$height = height;
    _resultData['height'] = l$height;
    final l$durationMs = durationMs;
    _resultData['durationMs'] = l$durationMs;
    final l$blurHash = blurHash;
    _resultData['blurHash'] = l$blurHash;
    final l$favorite = favorite;
    _resultData['favorite'] = l$favorite;
    final l$nodeUrl = nodeUrl;
    _resultData['nodeUrl'] = l$nodeUrl;
    final l$mediaFileId = mediaFileId;
    _resultData['mediaFileId'] = l$mediaFileId;
    final l$hasPreview = hasPreview;
    _resultData['hasPreview'] = l$hasPreview;
    final l$fileName = fileName;
    _resultData['fileName'] = l$fileName;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$kind = kind;
    final l$takenAt = takenAt;
    final l$width = width;
    final l$height = height;
    final l$durationMs = durationMs;
    final l$blurHash = blurHash;
    final l$favorite = favorite;
    final l$nodeUrl = nodeUrl;
    final l$mediaFileId = mediaFileId;
    final l$hasPreview = hasPreview;
    final l$fileName = fileName;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$kind,
      l$takenAt,
      l$width,
      l$height,
      l$durationMs,
      l$blurHash,
      l$favorite,
      l$nodeUrl,
      l$mediaFileId,
      l$hasPreview,
      l$fileName,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$fragmentPhoto || runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$kind = kind;
    final lOther$kind = other.kind;
    if (l$kind != lOther$kind) {
      return false;
    }
    final l$takenAt = takenAt;
    final lOther$takenAt = other.takenAt;
    if (l$takenAt != lOther$takenAt) {
      return false;
    }
    final l$width = width;
    final lOther$width = other.width;
    if (l$width != lOther$width) {
      return false;
    }
    final l$height = height;
    final lOther$height = other.height;
    if (l$height != lOther$height) {
      return false;
    }
    final l$durationMs = durationMs;
    final lOther$durationMs = other.durationMs;
    if (l$durationMs != lOther$durationMs) {
      return false;
    }
    final l$blurHash = blurHash;
    final lOther$blurHash = other.blurHash;
    if (l$blurHash != lOther$blurHash) {
      return false;
    }
    final l$favorite = favorite;
    final lOther$favorite = other.favorite;
    if (l$favorite != lOther$favorite) {
      return false;
    }
    final l$nodeUrl = nodeUrl;
    final lOther$nodeUrl = other.nodeUrl;
    if (l$nodeUrl != lOther$nodeUrl) {
      return false;
    }
    final l$mediaFileId = mediaFileId;
    final lOther$mediaFileId = other.mediaFileId;
    if (l$mediaFileId != lOther$mediaFileId) {
      return false;
    }
    final l$hasPreview = hasPreview;
    final lOther$hasPreview = other.hasPreview;
    if (l$hasPreview != lOther$hasPreview) {
      return false;
    }
    final l$fileName = fileName;
    final lOther$fileName = other.fileName;
    if (l$fileName != lOther$fileName) {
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

extension UtilityExtension$Fragment$fragmentPhoto on Fragment$fragmentPhoto {
  CopyWith$Fragment$fragmentPhoto<Fragment$fragmentPhoto> get copyWith =>
      CopyWith$Fragment$fragmentPhoto(this, (i) => i);
}

abstract class CopyWith$Fragment$fragmentPhoto<TRes> {
  factory CopyWith$Fragment$fragmentPhoto(
    Fragment$fragmentPhoto instance,
    TRes Function(Fragment$fragmentPhoto) then,
  ) = _CopyWithImpl$Fragment$fragmentPhoto;

  factory CopyWith$Fragment$fragmentPhoto.stub(TRes res) =
      _CopyWithStubImpl$Fragment$fragmentPhoto;

  TRes call({
    String? id,
    Enum$PhotoKind? kind,
    String? takenAt,
    int? width,
    int? height,
    double? durationMs,
    String? blurHash,
    bool? favorite,
    String? nodeUrl,
    String? mediaFileId,
    bool? hasPreview,
    String? fileName,
    String? $__typename,
  });
}

class _CopyWithImpl$Fragment$fragmentPhoto<TRes>
    implements CopyWith$Fragment$fragmentPhoto<TRes> {
  _CopyWithImpl$Fragment$fragmentPhoto(this._instance, this._then);

  final Fragment$fragmentPhoto _instance;

  final TRes Function(Fragment$fragmentPhoto) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? kind = _undefined,
    Object? takenAt = _undefined,
    Object? width = _undefined,
    Object? height = _undefined,
    Object? durationMs = _undefined,
    Object? blurHash = _undefined,
    Object? favorite = _undefined,
    Object? nodeUrl = _undefined,
    Object? mediaFileId = _undefined,
    Object? hasPreview = _undefined,
    Object? fileName = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Fragment$fragmentPhoto(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      kind: kind == _undefined || kind == null
          ? _instance.kind
          : (kind as Enum$PhotoKind),
      takenAt: takenAt == _undefined || takenAt == null
          ? _instance.takenAt
          : (takenAt as String),
      width: width == _undefined ? _instance.width : (width as int?),
      height: height == _undefined ? _instance.height : (height as int?),
      durationMs: durationMs == _undefined
          ? _instance.durationMs
          : (durationMs as double?),
      blurHash: blurHash == _undefined
          ? _instance.blurHash
          : (blurHash as String?),
      favorite: favorite == _undefined || favorite == null
          ? _instance.favorite
          : (favorite as bool),
      nodeUrl: nodeUrl == _undefined || nodeUrl == null
          ? _instance.nodeUrl
          : (nodeUrl as String),
      mediaFileId: mediaFileId == _undefined
          ? _instance.mediaFileId
          : (mediaFileId as String?),
      hasPreview: hasPreview == _undefined || hasPreview == null
          ? _instance.hasPreview
          : (hasPreview as bool),
      fileName: fileName == _undefined || fileName == null
          ? _instance.fileName
          : (fileName as String),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Fragment$fragmentPhoto<TRes>
    implements CopyWith$Fragment$fragmentPhoto<TRes> {
  _CopyWithStubImpl$Fragment$fragmentPhoto(this._res);

  TRes _res;

  call({
    String? id,
    Enum$PhotoKind? kind,
    String? takenAt,
    int? width,
    int? height,
    double? durationMs,
    String? blurHash,
    bool? favorite,
    String? nodeUrl,
    String? mediaFileId,
    bool? hasPreview,
    String? fileName,
    String? $__typename,
  }) => _res;
}

const fragmentDefinitionfragmentPhoto = FragmentDefinitionNode(
  name: NameNode(value: 'fragmentPhoto'),
  typeCondition: TypeConditionNode(
    on: NamedTypeNode(name: NameNode(value: 'Photo'), isNonNull: false),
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
        name: NameNode(value: 'kind'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'takenAt'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'width'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'height'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'durationMs'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'blurHash'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'favorite'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'nodeUrl'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'mediaFileId'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'hasPreview'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'fileName'),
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
);
const documentNodeFragmentfragmentPhoto = DocumentNode(
  definitions: [fragmentDefinitionfragmentPhoto],
);
