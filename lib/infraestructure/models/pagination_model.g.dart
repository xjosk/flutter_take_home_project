// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pagination_model.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<PaginationModel> _$paginationModelSerializer =
    _$PaginationModelSerializer();

class _$PaginationModelSerializer
    implements StructuredSerializer<PaginationModel> {
  @override
  final Iterable<Type> types = const [PaginationModel, _$PaginationModel];
  @override
  final String wireName = 'PaginationModel';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    PaginationModel object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[
      'results',
      serializers.serialize(
        object.results,
        specifiedType: const FullType(BuiltList, const [
          const FullType(PokemonModel),
        ]),
      ),
      'count',
      serializers.serialize(object.count, specifiedType: const FullType(int)),
    ];
    Object? value;
    value = object.next;
    if (value != null) {
      result
        ..add('next')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(String)),
        );
    }
    value = object.previous;
    if (value != null) {
      result
        ..add('previous')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(String)),
        );
    }
    return result;
  }

  @override
  PaginationModel deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PaginationModelBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'results':
          result.results.replace(
            serializers.deserialize(
                  value,
                  specifiedType: const FullType(BuiltList, const [
                    const FullType(PokemonModel),
                  ]),
                )!
                as BuiltList<Object?>,
          );
          break;
        case 'count':
          result.count =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(int),
                  )!
                  as int;
          break;
        case 'next':
          result.next =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String?;
          break;
        case 'previous':
          result.previous =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String?;
          break;
      }
    }

    return result.build();
  }
}

class _$PaginationModel extends PaginationModel {
  @override
  final BuiltList<PokemonModel> results;
  @override
  final int count;
  @override
  final String? next;
  @override
  final String? previous;

  factory _$PaginationModel([void Function(PaginationModelBuilder)? updates]) =>
      (PaginationModelBuilder()..update(updates))._build();

  _$PaginationModel._({
    required this.results,
    required this.count,
    this.next,
    this.previous,
  }) : super._();
  @override
  PaginationModel rebuild(void Function(PaginationModelBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PaginationModelBuilder toBuilder() => PaginationModelBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PaginationModel &&
        results == other.results &&
        count == other.count &&
        next == other.next &&
        previous == other.previous;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, results.hashCode);
    _$hash = $jc(_$hash, count.hashCode);
    _$hash = $jc(_$hash, next.hashCode);
    _$hash = $jc(_$hash, previous.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PaginationModel')
          ..add('results', results)
          ..add('count', count)
          ..add('next', next)
          ..add('previous', previous))
        .toString();
  }
}

class PaginationModelBuilder
    implements Builder<PaginationModel, PaginationModelBuilder> {
  _$PaginationModel? _$v;

  ListBuilder<PokemonModel>? _results;
  ListBuilder<PokemonModel> get results =>
      _$this._results ??= ListBuilder<PokemonModel>();
  set results(ListBuilder<PokemonModel>? results) => _$this._results = results;

  int? _count;
  int? get count => _$this._count;
  set count(int? count) => _$this._count = count;

  String? _next;
  String? get next => _$this._next;
  set next(String? next) => _$this._next = next;

  String? _previous;
  String? get previous => _$this._previous;
  set previous(String? previous) => _$this._previous = previous;

  PaginationModelBuilder();

  PaginationModelBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _results = $v.results.toBuilder();
      _count = $v.count;
      _next = $v.next;
      _previous = $v.previous;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PaginationModel other) {
    _$v = other as _$PaginationModel;
  }

  @override
  void update(void Function(PaginationModelBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PaginationModel build() => _build();

  _$PaginationModel _build() {
    _$PaginationModel _$result;
    try {
      _$result =
          _$v ??
          _$PaginationModel._(
            results: results.build(),
            count: BuiltValueNullFieldError.checkNotNull(
              count,
              r'PaginationModel',
              'count',
            ),
            next: next,
            previous: previous,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'results';
        results.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'PaginationModel',
          _$failedField,
          e.toString(),
        );
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
