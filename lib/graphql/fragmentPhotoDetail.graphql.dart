import 'fragmentPhoto.graphql.dart';

import 'package:gql/ast.dart';

import 'schema.graphql.dart';

class Fragment$fragmentPhotoDetail implements Fragment$fragmentPhoto {
  Fragment$fragmentPhotoDetail({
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
    this.takenAtOffsetMinutes,
    required this.folder,
    required this.sizeBytes,
    this.mimeType,
    this.make,
    this.model,
    this.lens,
    this.fNumber,
    this.exposureTime,
    this.iso,
    this.focalLength,
    this.latitude,
    this.longitude,
    this.altitude,
    required this.browserDecodable,
    this.trashedAt,
    required this.canDelete,
    this.place,
    this.uploadedBy,
    required this.albums,
  });

  factory Fragment$fragmentPhotoDetail.fromJson(Map<String, dynamic> json) {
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
    final l$takenAtOffsetMinutes = json['takenAtOffsetMinutes'];
    final l$folder = json['folder'];
    final l$sizeBytes = json['sizeBytes'];
    final l$mimeType = json['mimeType'];
    final l$make = json['make'];
    final l$model = json['model'];
    final l$lens = json['lens'];
    final l$fNumber = json['fNumber'];
    final l$exposureTime = json['exposureTime'];
    final l$iso = json['iso'];
    final l$focalLength = json['focalLength'];
    final l$latitude = json['latitude'];
    final l$longitude = json['longitude'];
    final l$altitude = json['altitude'];
    final l$browserDecodable = json['browserDecodable'];
    final l$trashedAt = json['trashedAt'];
    final l$canDelete = json['canDelete'];
    final l$place = json['place'];
    final l$uploadedBy = json['uploadedBy'];
    final l$albums = json['albums'];
    return Fragment$fragmentPhotoDetail(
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
      takenAtOffsetMinutes: (l$takenAtOffsetMinutes as int?),
      folder: (l$folder as String),
      sizeBytes: (l$sizeBytes as num).toDouble(),
      mimeType: (l$mimeType as String?),
      make: (l$make as String?),
      model: (l$model as String?),
      lens: (l$lens as String?),
      fNumber: (l$fNumber as num?)?.toDouble(),
      exposureTime: (l$exposureTime as String?),
      iso: (l$iso as int?),
      focalLength: (l$focalLength as num?)?.toDouble(),
      latitude: (l$latitude as num?)?.toDouble(),
      longitude: (l$longitude as num?)?.toDouble(),
      altitude: (l$altitude as num?)?.toDouble(),
      browserDecodable: (l$browserDecodable as bool),
      trashedAt: (l$trashedAt as String?),
      canDelete: (l$canDelete as bool),
      place: l$place == null
          ? null
          : Fragment$fragmentPhotoDetail$place.fromJson(
              (l$place as Map<String, dynamic>),
            ),
      uploadedBy: l$uploadedBy == null
          ? null
          : Fragment$fragmentPhotoDetail$uploadedBy.fromJson(
              (l$uploadedBy as Map<String, dynamic>),
            ),
      albums: (l$albums as List<dynamic>)
          .map(
            (e) => Fragment$fragmentPhotoDetail$albums.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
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

  final int? takenAtOffsetMinutes;

  final String folder;

  final double sizeBytes;

  final String? mimeType;

  final String? make;

  final String? model;

  final String? lens;

  final double? fNumber;

  final String? exposureTime;

  final int? iso;

  final double? focalLength;

  final double? latitude;

  final double? longitude;

  final double? altitude;

  final bool browserDecodable;

  final String? trashedAt;

  final bool canDelete;

  final Fragment$fragmentPhotoDetail$place? place;

  final Fragment$fragmentPhotoDetail$uploadedBy? uploadedBy;

  final List<Fragment$fragmentPhotoDetail$albums> albums;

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
    final l$takenAtOffsetMinutes = takenAtOffsetMinutes;
    _resultData['takenAtOffsetMinutes'] = l$takenAtOffsetMinutes;
    final l$folder = folder;
    _resultData['folder'] = l$folder;
    final l$sizeBytes = sizeBytes;
    _resultData['sizeBytes'] = l$sizeBytes;
    final l$mimeType = mimeType;
    _resultData['mimeType'] = l$mimeType;
    final l$make = make;
    _resultData['make'] = l$make;
    final l$model = model;
    _resultData['model'] = l$model;
    final l$lens = lens;
    _resultData['lens'] = l$lens;
    final l$fNumber = fNumber;
    _resultData['fNumber'] = l$fNumber;
    final l$exposureTime = exposureTime;
    _resultData['exposureTime'] = l$exposureTime;
    final l$iso = iso;
    _resultData['iso'] = l$iso;
    final l$focalLength = focalLength;
    _resultData['focalLength'] = l$focalLength;
    final l$latitude = latitude;
    _resultData['latitude'] = l$latitude;
    final l$longitude = longitude;
    _resultData['longitude'] = l$longitude;
    final l$altitude = altitude;
    _resultData['altitude'] = l$altitude;
    final l$browserDecodable = browserDecodable;
    _resultData['browserDecodable'] = l$browserDecodable;
    final l$trashedAt = trashedAt;
    _resultData['trashedAt'] = l$trashedAt;
    final l$canDelete = canDelete;
    _resultData['canDelete'] = l$canDelete;
    final l$place = place;
    _resultData['place'] = l$place?.toJson();
    final l$uploadedBy = uploadedBy;
    _resultData['uploadedBy'] = l$uploadedBy?.toJson();
    final l$albums = albums;
    _resultData['albums'] = l$albums.map((e) => e.toJson()).toList();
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
    final l$takenAtOffsetMinutes = takenAtOffsetMinutes;
    final l$folder = folder;
    final l$sizeBytes = sizeBytes;
    final l$mimeType = mimeType;
    final l$make = make;
    final l$model = model;
    final l$lens = lens;
    final l$fNumber = fNumber;
    final l$exposureTime = exposureTime;
    final l$iso = iso;
    final l$focalLength = focalLength;
    final l$latitude = latitude;
    final l$longitude = longitude;
    final l$altitude = altitude;
    final l$browserDecodable = browserDecodable;
    final l$trashedAt = trashedAt;
    final l$canDelete = canDelete;
    final l$place = place;
    final l$uploadedBy = uploadedBy;
    final l$albums = albums;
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
      l$takenAtOffsetMinutes,
      l$folder,
      l$sizeBytes,
      l$mimeType,
      l$make,
      l$model,
      l$lens,
      l$fNumber,
      l$exposureTime,
      l$iso,
      l$focalLength,
      l$latitude,
      l$longitude,
      l$altitude,
      l$browserDecodable,
      l$trashedAt,
      l$canDelete,
      l$place,
      l$uploadedBy,
      Object.hashAll(l$albums.map((v) => v)),
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$fragmentPhotoDetail ||
        runtimeType != other.runtimeType) {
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
    final l$takenAtOffsetMinutes = takenAtOffsetMinutes;
    final lOther$takenAtOffsetMinutes = other.takenAtOffsetMinutes;
    if (l$takenAtOffsetMinutes != lOther$takenAtOffsetMinutes) {
      return false;
    }
    final l$folder = folder;
    final lOther$folder = other.folder;
    if (l$folder != lOther$folder) {
      return false;
    }
    final l$sizeBytes = sizeBytes;
    final lOther$sizeBytes = other.sizeBytes;
    if (l$sizeBytes != lOther$sizeBytes) {
      return false;
    }
    final l$mimeType = mimeType;
    final lOther$mimeType = other.mimeType;
    if (l$mimeType != lOther$mimeType) {
      return false;
    }
    final l$make = make;
    final lOther$make = other.make;
    if (l$make != lOther$make) {
      return false;
    }
    final l$model = model;
    final lOther$model = other.model;
    if (l$model != lOther$model) {
      return false;
    }
    final l$lens = lens;
    final lOther$lens = other.lens;
    if (l$lens != lOther$lens) {
      return false;
    }
    final l$fNumber = fNumber;
    final lOther$fNumber = other.fNumber;
    if (l$fNumber != lOther$fNumber) {
      return false;
    }
    final l$exposureTime = exposureTime;
    final lOther$exposureTime = other.exposureTime;
    if (l$exposureTime != lOther$exposureTime) {
      return false;
    }
    final l$iso = iso;
    final lOther$iso = other.iso;
    if (l$iso != lOther$iso) {
      return false;
    }
    final l$focalLength = focalLength;
    final lOther$focalLength = other.focalLength;
    if (l$focalLength != lOther$focalLength) {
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
    final l$altitude = altitude;
    final lOther$altitude = other.altitude;
    if (l$altitude != lOther$altitude) {
      return false;
    }
    final l$browserDecodable = browserDecodable;
    final lOther$browserDecodable = other.browserDecodable;
    if (l$browserDecodable != lOther$browserDecodable) {
      return false;
    }
    final l$trashedAt = trashedAt;
    final lOther$trashedAt = other.trashedAt;
    if (l$trashedAt != lOther$trashedAt) {
      return false;
    }
    final l$canDelete = canDelete;
    final lOther$canDelete = other.canDelete;
    if (l$canDelete != lOther$canDelete) {
      return false;
    }
    final l$place = place;
    final lOther$place = other.place;
    if (l$place != lOther$place) {
      return false;
    }
    final l$uploadedBy = uploadedBy;
    final lOther$uploadedBy = other.uploadedBy;
    if (l$uploadedBy != lOther$uploadedBy) {
      return false;
    }
    final l$albums = albums;
    final lOther$albums = other.albums;
    if (l$albums.length != lOther$albums.length) {
      return false;
    }
    for (int i = 0; i < l$albums.length; i++) {
      final l$albums$entry = l$albums[i];
      final lOther$albums$entry = lOther$albums[i];
      if (l$albums$entry != lOther$albums$entry) {
        return false;
      }
    }
    return true;
  }
}

extension UtilityExtension$Fragment$fragmentPhotoDetail
    on Fragment$fragmentPhotoDetail {
  CopyWith$Fragment$fragmentPhotoDetail<Fragment$fragmentPhotoDetail>
  get copyWith => CopyWith$Fragment$fragmentPhotoDetail(this, (i) => i);
}

abstract class CopyWith$Fragment$fragmentPhotoDetail<TRes> {
  factory CopyWith$Fragment$fragmentPhotoDetail(
    Fragment$fragmentPhotoDetail instance,
    TRes Function(Fragment$fragmentPhotoDetail) then,
  ) = _CopyWithImpl$Fragment$fragmentPhotoDetail;

  factory CopyWith$Fragment$fragmentPhotoDetail.stub(TRes res) =
      _CopyWithStubImpl$Fragment$fragmentPhotoDetail;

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
    int? takenAtOffsetMinutes,
    String? folder,
    double? sizeBytes,
    String? mimeType,
    String? make,
    String? model,
    String? lens,
    double? fNumber,
    String? exposureTime,
    int? iso,
    double? focalLength,
    double? latitude,
    double? longitude,
    double? altitude,
    bool? browserDecodable,
    String? trashedAt,
    bool? canDelete,
    Fragment$fragmentPhotoDetail$place? place,
    Fragment$fragmentPhotoDetail$uploadedBy? uploadedBy,
    List<Fragment$fragmentPhotoDetail$albums>? albums,
  });
  CopyWith$Fragment$fragmentPhotoDetail$place<TRes> get place;
  CopyWith$Fragment$fragmentPhotoDetail$uploadedBy<TRes> get uploadedBy;
  TRes albums(
    Iterable<Fragment$fragmentPhotoDetail$albums> Function(
      Iterable<
        CopyWith$Fragment$fragmentPhotoDetail$albums<
          Fragment$fragmentPhotoDetail$albums
        >
      >,
    )
    _fn,
  );
}

class _CopyWithImpl$Fragment$fragmentPhotoDetail<TRes>
    implements CopyWith$Fragment$fragmentPhotoDetail<TRes> {
  _CopyWithImpl$Fragment$fragmentPhotoDetail(this._instance, this._then);

  final Fragment$fragmentPhotoDetail _instance;

  final TRes Function(Fragment$fragmentPhotoDetail) _then;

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
    Object? takenAtOffsetMinutes = _undefined,
    Object? folder = _undefined,
    Object? sizeBytes = _undefined,
    Object? mimeType = _undefined,
    Object? make = _undefined,
    Object? model = _undefined,
    Object? lens = _undefined,
    Object? fNumber = _undefined,
    Object? exposureTime = _undefined,
    Object? iso = _undefined,
    Object? focalLength = _undefined,
    Object? latitude = _undefined,
    Object? longitude = _undefined,
    Object? altitude = _undefined,
    Object? browserDecodable = _undefined,
    Object? trashedAt = _undefined,
    Object? canDelete = _undefined,
    Object? place = _undefined,
    Object? uploadedBy = _undefined,
    Object? albums = _undefined,
  }) => _then(
    Fragment$fragmentPhotoDetail(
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
      takenAtOffsetMinutes: takenAtOffsetMinutes == _undefined
          ? _instance.takenAtOffsetMinutes
          : (takenAtOffsetMinutes as int?),
      folder: folder == _undefined || folder == null
          ? _instance.folder
          : (folder as String),
      sizeBytes: sizeBytes == _undefined || sizeBytes == null
          ? _instance.sizeBytes
          : (sizeBytes as double),
      mimeType: mimeType == _undefined
          ? _instance.mimeType
          : (mimeType as String?),
      make: make == _undefined ? _instance.make : (make as String?),
      model: model == _undefined ? _instance.model : (model as String?),
      lens: lens == _undefined ? _instance.lens : (lens as String?),
      fNumber: fNumber == _undefined ? _instance.fNumber : (fNumber as double?),
      exposureTime: exposureTime == _undefined
          ? _instance.exposureTime
          : (exposureTime as String?),
      iso: iso == _undefined ? _instance.iso : (iso as int?),
      focalLength: focalLength == _undefined
          ? _instance.focalLength
          : (focalLength as double?),
      latitude: latitude == _undefined
          ? _instance.latitude
          : (latitude as double?),
      longitude: longitude == _undefined
          ? _instance.longitude
          : (longitude as double?),
      altitude: altitude == _undefined
          ? _instance.altitude
          : (altitude as double?),
      browserDecodable:
          browserDecodable == _undefined || browserDecodable == null
          ? _instance.browserDecodable
          : (browserDecodable as bool),
      trashedAt: trashedAt == _undefined
          ? _instance.trashedAt
          : (trashedAt as String?),
      canDelete: canDelete == _undefined || canDelete == null
          ? _instance.canDelete
          : (canDelete as bool),
      place: place == _undefined
          ? _instance.place
          : (place as Fragment$fragmentPhotoDetail$place?),
      uploadedBy: uploadedBy == _undefined
          ? _instance.uploadedBy
          : (uploadedBy as Fragment$fragmentPhotoDetail$uploadedBy?),
      albums: albums == _undefined || albums == null
          ? _instance.albums
          : (albums as List<Fragment$fragmentPhotoDetail$albums>),
    ),
  );

  CopyWith$Fragment$fragmentPhotoDetail$place<TRes> get place {
    final local$place = _instance.place;
    return local$place == null
        ? CopyWith$Fragment$fragmentPhotoDetail$place.stub(_then(_instance))
        : CopyWith$Fragment$fragmentPhotoDetail$place(
            local$place,
            (e) => call(place: e),
          );
  }

  CopyWith$Fragment$fragmentPhotoDetail$uploadedBy<TRes> get uploadedBy {
    final local$uploadedBy = _instance.uploadedBy;
    return local$uploadedBy == null
        ? CopyWith$Fragment$fragmentPhotoDetail$uploadedBy.stub(
            _then(_instance),
          )
        : CopyWith$Fragment$fragmentPhotoDetail$uploadedBy(
            local$uploadedBy,
            (e) => call(uploadedBy: e),
          );
  }

  TRes albums(
    Iterable<Fragment$fragmentPhotoDetail$albums> Function(
      Iterable<
        CopyWith$Fragment$fragmentPhotoDetail$albums<
          Fragment$fragmentPhotoDetail$albums
        >
      >,
    )
    _fn,
  ) => call(
    albums: _fn(
      _instance.albums.map(
        (e) => CopyWith$Fragment$fragmentPhotoDetail$albums(e, (i) => i),
      ),
    ).toList(),
  );
}

class _CopyWithStubImpl$Fragment$fragmentPhotoDetail<TRes>
    implements CopyWith$Fragment$fragmentPhotoDetail<TRes> {
  _CopyWithStubImpl$Fragment$fragmentPhotoDetail(this._res);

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
    int? takenAtOffsetMinutes,
    String? folder,
    double? sizeBytes,
    String? mimeType,
    String? make,
    String? model,
    String? lens,
    double? fNumber,
    String? exposureTime,
    int? iso,
    double? focalLength,
    double? latitude,
    double? longitude,
    double? altitude,
    bool? browserDecodable,
    String? trashedAt,
    bool? canDelete,
    Fragment$fragmentPhotoDetail$place? place,
    Fragment$fragmentPhotoDetail$uploadedBy? uploadedBy,
    List<Fragment$fragmentPhotoDetail$albums>? albums,
  }) => _res;

  CopyWith$Fragment$fragmentPhotoDetail$place<TRes> get place =>
      CopyWith$Fragment$fragmentPhotoDetail$place.stub(_res);

  CopyWith$Fragment$fragmentPhotoDetail$uploadedBy<TRes> get uploadedBy =>
      CopyWith$Fragment$fragmentPhotoDetail$uploadedBy.stub(_res);

  albums(_fn) => _res;
}

const fragmentDefinitionfragmentPhotoDetail = FragmentDefinitionNode(
  name: NameNode(value: 'fragmentPhotoDetail'),
  typeCondition: TypeConditionNode(
    on: NamedTypeNode(name: NameNode(value: 'Photo'), isNonNull: false),
  ),
  directives: [],
  selectionSet: SelectionSetNode(
    selections: [
      FragmentSpreadNode(
        name: NameNode(value: 'fragmentPhoto'),
        directives: [],
      ),
      FieldNode(
        name: NameNode(value: 'takenAtOffsetMinutes'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'folder'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'sizeBytes'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'mimeType'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'make'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'model'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'lens'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'fNumber'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'exposureTime'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'iso'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'focalLength'),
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
        name: NameNode(value: 'altitude'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'browserDecodable'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'trashedAt'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'canDelete'),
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
        name: NameNode(value: 'uploadedBy'),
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
        name: NameNode(value: 'albums'),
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
);
const documentNodeFragmentfragmentPhotoDetail = DocumentNode(
  definitions: [
    fragmentDefinitionfragmentPhotoDetail,
    fragmentDefinitionfragmentPhoto,
  ],
);

class Fragment$fragmentPhotoDetail$place {
  Fragment$fragmentPhotoDetail$place({
    required this.id,
    required this.name,
    this.state,
    this.country,
    this.countryCode,
    required this.latitude,
    required this.longitude,
    this.$__typename = 'PhotoPlace',
  });

  factory Fragment$fragmentPhotoDetail$place.fromJson(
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
    return Fragment$fragmentPhotoDetail$place(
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
    if (other is! Fragment$fragmentPhotoDetail$place ||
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

extension UtilityExtension$Fragment$fragmentPhotoDetail$place
    on Fragment$fragmentPhotoDetail$place {
  CopyWith$Fragment$fragmentPhotoDetail$place<
    Fragment$fragmentPhotoDetail$place
  >
  get copyWith => CopyWith$Fragment$fragmentPhotoDetail$place(this, (i) => i);
}

abstract class CopyWith$Fragment$fragmentPhotoDetail$place<TRes> {
  factory CopyWith$Fragment$fragmentPhotoDetail$place(
    Fragment$fragmentPhotoDetail$place instance,
    TRes Function(Fragment$fragmentPhotoDetail$place) then,
  ) = _CopyWithImpl$Fragment$fragmentPhotoDetail$place;

  factory CopyWith$Fragment$fragmentPhotoDetail$place.stub(TRes res) =
      _CopyWithStubImpl$Fragment$fragmentPhotoDetail$place;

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

class _CopyWithImpl$Fragment$fragmentPhotoDetail$place<TRes>
    implements CopyWith$Fragment$fragmentPhotoDetail$place<TRes> {
  _CopyWithImpl$Fragment$fragmentPhotoDetail$place(this._instance, this._then);

  final Fragment$fragmentPhotoDetail$place _instance;

  final TRes Function(Fragment$fragmentPhotoDetail$place) _then;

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
    Fragment$fragmentPhotoDetail$place(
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

class _CopyWithStubImpl$Fragment$fragmentPhotoDetail$place<TRes>
    implements CopyWith$Fragment$fragmentPhotoDetail$place<TRes> {
  _CopyWithStubImpl$Fragment$fragmentPhotoDetail$place(this._res);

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

class Fragment$fragmentPhotoDetail$uploadedBy {
  Fragment$fragmentPhotoDetail$uploadedBy({
    required this.id,
    this.name,
    this.$__typename = 'ShareableUser',
  });

  factory Fragment$fragmentPhotoDetail$uploadedBy.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$name = json['name'];
    final l$$__typename = json['__typename'];
    return Fragment$fragmentPhotoDetail$uploadedBy(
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
    if (other is! Fragment$fragmentPhotoDetail$uploadedBy ||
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

extension UtilityExtension$Fragment$fragmentPhotoDetail$uploadedBy
    on Fragment$fragmentPhotoDetail$uploadedBy {
  CopyWith$Fragment$fragmentPhotoDetail$uploadedBy<
    Fragment$fragmentPhotoDetail$uploadedBy
  >
  get copyWith =>
      CopyWith$Fragment$fragmentPhotoDetail$uploadedBy(this, (i) => i);
}

abstract class CopyWith$Fragment$fragmentPhotoDetail$uploadedBy<TRes> {
  factory CopyWith$Fragment$fragmentPhotoDetail$uploadedBy(
    Fragment$fragmentPhotoDetail$uploadedBy instance,
    TRes Function(Fragment$fragmentPhotoDetail$uploadedBy) then,
  ) = _CopyWithImpl$Fragment$fragmentPhotoDetail$uploadedBy;

  factory CopyWith$Fragment$fragmentPhotoDetail$uploadedBy.stub(TRes res) =
      _CopyWithStubImpl$Fragment$fragmentPhotoDetail$uploadedBy;

  TRes call({String? id, String? name, String? $__typename});
}

class _CopyWithImpl$Fragment$fragmentPhotoDetail$uploadedBy<TRes>
    implements CopyWith$Fragment$fragmentPhotoDetail$uploadedBy<TRes> {
  _CopyWithImpl$Fragment$fragmentPhotoDetail$uploadedBy(
    this._instance,
    this._then,
  );

  final Fragment$fragmentPhotoDetail$uploadedBy _instance;

  final TRes Function(Fragment$fragmentPhotoDetail$uploadedBy) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? name = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Fragment$fragmentPhotoDetail$uploadedBy(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      name: name == _undefined ? _instance.name : (name as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Fragment$fragmentPhotoDetail$uploadedBy<TRes>
    implements CopyWith$Fragment$fragmentPhotoDetail$uploadedBy<TRes> {
  _CopyWithStubImpl$Fragment$fragmentPhotoDetail$uploadedBy(this._res);

  TRes _res;

  call({String? id, String? name, String? $__typename}) => _res;
}

class Fragment$fragmentPhotoDetail$albums {
  Fragment$fragmentPhotoDetail$albums({
    required this.id,
    required this.name,
    this.$__typename = 'PhotoAlbum',
  });

  factory Fragment$fragmentPhotoDetail$albums.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$name = json['name'];
    final l$$__typename = json['__typename'];
    return Fragment$fragmentPhotoDetail$albums(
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
    if (other is! Fragment$fragmentPhotoDetail$albums ||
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

extension UtilityExtension$Fragment$fragmentPhotoDetail$albums
    on Fragment$fragmentPhotoDetail$albums {
  CopyWith$Fragment$fragmentPhotoDetail$albums<
    Fragment$fragmentPhotoDetail$albums
  >
  get copyWith => CopyWith$Fragment$fragmentPhotoDetail$albums(this, (i) => i);
}

abstract class CopyWith$Fragment$fragmentPhotoDetail$albums<TRes> {
  factory CopyWith$Fragment$fragmentPhotoDetail$albums(
    Fragment$fragmentPhotoDetail$albums instance,
    TRes Function(Fragment$fragmentPhotoDetail$albums) then,
  ) = _CopyWithImpl$Fragment$fragmentPhotoDetail$albums;

  factory CopyWith$Fragment$fragmentPhotoDetail$albums.stub(TRes res) =
      _CopyWithStubImpl$Fragment$fragmentPhotoDetail$albums;

  TRes call({String? id, String? name, String? $__typename});
}

class _CopyWithImpl$Fragment$fragmentPhotoDetail$albums<TRes>
    implements CopyWith$Fragment$fragmentPhotoDetail$albums<TRes> {
  _CopyWithImpl$Fragment$fragmentPhotoDetail$albums(this._instance, this._then);

  final Fragment$fragmentPhotoDetail$albums _instance;

  final TRes Function(Fragment$fragmentPhotoDetail$albums) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? name = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Fragment$fragmentPhotoDetail$albums(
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

class _CopyWithStubImpl$Fragment$fragmentPhotoDetail$albums<TRes>
    implements CopyWith$Fragment$fragmentPhotoDetail$albums<TRes> {
  _CopyWithStubImpl$Fragment$fragmentPhotoDetail$albums(this._res);

  TRes _res;

  call({String? id, String? name, String? $__typename}) => _res;
}
