import 'package:gql/ast.dart';

class Variables$Mutation$endPlayback {
  factory Variables$Mutation$endPlayback({required String playQueueId}) =>
      Variables$Mutation$endPlayback._({r'playQueueId': playQueueId});

  Variables$Mutation$endPlayback._(this._$data);

  factory Variables$Mutation$endPlayback.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$playQueueId = data['playQueueId'];
    result$data['playQueueId'] = (l$playQueueId as String);
    return Variables$Mutation$endPlayback._(result$data);
  }

  Map<String, dynamic> _$data;

  String get playQueueId => (_$data['playQueueId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$playQueueId = playQueueId;
    result$data['playQueueId'] = l$playQueueId;
    return result$data;
  }

  CopyWith$Variables$Mutation$endPlayback<Variables$Mutation$endPlayback>
  get copyWith => CopyWith$Variables$Mutation$endPlayback(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$endPlayback ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$playQueueId = playQueueId;
    final lOther$playQueueId = other.playQueueId;
    if (l$playQueueId != lOther$playQueueId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$playQueueId = playQueueId;
    return Object.hashAll([l$playQueueId]);
  }
}

abstract class CopyWith$Variables$Mutation$endPlayback<TRes> {
  factory CopyWith$Variables$Mutation$endPlayback(
    Variables$Mutation$endPlayback instance,
    TRes Function(Variables$Mutation$endPlayback) then,
  ) = _CopyWithImpl$Variables$Mutation$endPlayback;

  factory CopyWith$Variables$Mutation$endPlayback.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$endPlayback;

  TRes call({String? playQueueId});
}

class _CopyWithImpl$Variables$Mutation$endPlayback<TRes>
    implements CopyWith$Variables$Mutation$endPlayback<TRes> {
  _CopyWithImpl$Variables$Mutation$endPlayback(this._instance, this._then);

  final Variables$Mutation$endPlayback _instance;

  final TRes Function(Variables$Mutation$endPlayback) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? playQueueId = _undefined}) => _then(
    Variables$Mutation$endPlayback._({
      ..._instance._$data,
      if (playQueueId != _undefined && playQueueId != null)
        'playQueueId': (playQueueId as String),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$endPlayback<TRes>
    implements CopyWith$Variables$Mutation$endPlayback<TRes> {
  _CopyWithStubImpl$Variables$Mutation$endPlayback(this._res);

  TRes _res;

  call({String? playQueueId}) => _res;
}

class Mutation$endPlayback {
  Mutation$endPlayback({
    required this.endPlayback,
    this.$__typename = 'Mutation',
  });

  factory Mutation$endPlayback.fromJson(Map<String, dynamic> json) {
    final l$endPlayback = json['endPlayback'];
    final l$$__typename = json['__typename'];
    return Mutation$endPlayback(
      endPlayback: (l$endPlayback as bool),
      $__typename: (l$$__typename as String),
    );
  }

  final bool endPlayback;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$endPlayback = endPlayback;
    _resultData['endPlayback'] = l$endPlayback;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$endPlayback = endPlayback;
    final l$$__typename = $__typename;
    return Object.hashAll([l$endPlayback, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$endPlayback || runtimeType != other.runtimeType) {
      return false;
    }
    final l$endPlayback = endPlayback;
    final lOther$endPlayback = other.endPlayback;
    if (l$endPlayback != lOther$endPlayback) {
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

extension UtilityExtension$Mutation$endPlayback on Mutation$endPlayback {
  CopyWith$Mutation$endPlayback<Mutation$endPlayback> get copyWith =>
      CopyWith$Mutation$endPlayback(this, (i) => i);
}

abstract class CopyWith$Mutation$endPlayback<TRes> {
  factory CopyWith$Mutation$endPlayback(
    Mutation$endPlayback instance,
    TRes Function(Mutation$endPlayback) then,
  ) = _CopyWithImpl$Mutation$endPlayback;

  factory CopyWith$Mutation$endPlayback.stub(TRes res) =
      _CopyWithStubImpl$Mutation$endPlayback;

  TRes call({bool? endPlayback, String? $__typename});
}

class _CopyWithImpl$Mutation$endPlayback<TRes>
    implements CopyWith$Mutation$endPlayback<TRes> {
  _CopyWithImpl$Mutation$endPlayback(this._instance, this._then);

  final Mutation$endPlayback _instance;

  final TRes Function(Mutation$endPlayback) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? endPlayback = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$endPlayback(
      endPlayback: endPlayback == _undefined || endPlayback == null
          ? _instance.endPlayback
          : (endPlayback as bool),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$endPlayback<TRes>
    implements CopyWith$Mutation$endPlayback<TRes> {
  _CopyWithStubImpl$Mutation$endPlayback(this._res);

  TRes _res;

  call({bool? endPlayback, String? $__typename}) => _res;
}

const documentNodeMutationendPlayback = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'endPlayback'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'playQueueId')),
          type: NamedTypeNode(name: NameNode(value: 'ID'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'endPlayback'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'playQueueId'),
                value: VariableNode(name: NameNode(value: 'playQueueId')),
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
