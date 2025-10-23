// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_model.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PokemonModel extends PokemonModel {
  @override
  final String name;
  @override
  final String url;
  @override
  final String image;
  @override
  final Color backgroundColor;

  factory _$PokemonModel([void Function(PokemonModelBuilder)? updates]) =>
      (PokemonModelBuilder()..update(updates))._build();

  _$PokemonModel._({
    required this.name,
    required this.url,
    required this.image,
    required this.backgroundColor,
  }) : super._();
  @override
  PokemonModel rebuild(void Function(PokemonModelBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PokemonModelBuilder toBuilder() => PokemonModelBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PokemonModel &&
        name == other.name &&
        url == other.url &&
        image == other.image &&
        backgroundColor == other.backgroundColor;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, url.hashCode);
    _$hash = $jc(_$hash, image.hashCode);
    _$hash = $jc(_$hash, backgroundColor.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PokemonModel')
          ..add('name', name)
          ..add('url', url)
          ..add('image', image)
          ..add('backgroundColor', backgroundColor))
        .toString();
  }
}

class PokemonModelBuilder
    implements Builder<PokemonModel, PokemonModelBuilder> {
  _$PokemonModel? _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _url;
  String? get url => _$this._url;
  set url(String? url) => _$this._url = url;

  String? _image;
  String? get image => _$this._image;
  set image(String? image) => _$this._image = image;

  Color? _backgroundColor;
  Color? get backgroundColor => _$this._backgroundColor;
  set backgroundColor(Color? backgroundColor) =>
      _$this._backgroundColor = backgroundColor;

  PokemonModelBuilder();

  PokemonModelBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _url = $v.url;
      _image = $v.image;
      _backgroundColor = $v.backgroundColor;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PokemonModel other) {
    _$v = other as _$PokemonModel;
  }

  @override
  void update(void Function(PokemonModelBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PokemonModel build() => _build();

  _$PokemonModel _build() {
    final _$result =
        _$v ??
        _$PokemonModel._(
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'PokemonModel',
            'name',
          ),
          url: BuiltValueNullFieldError.checkNotNull(
            url,
            r'PokemonModel',
            'url',
          ),
          image: BuiltValueNullFieldError.checkNotNull(
            image,
            r'PokemonModel',
            'image',
          ),
          backgroundColor: BuiltValueNullFieldError.checkNotNull(
            backgroundColor,
            r'PokemonModel',
            'backgroundColor',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
