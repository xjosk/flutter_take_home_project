// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_user_model.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<AppUserModel> _$appUserModelSerializer = _$AppUserModelSerializer();

class _$AppUserModelSerializer implements StructuredSerializer<AppUserModel> {
  @override
  final Iterable<Type> types = const [AppUserModel, _$AppUserModel];
  @override
  final String wireName = 'AppUserModel';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    AppUserModel object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[
      'user',
      serializers.serialize(object.user, specifiedType: const FullType(String)),
    ];

    return result;
  }

  @override
  AppUserModel deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AppUserModelBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'user':
          result.user =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )!
                  as String;
          break;
      }
    }

    return result.build();
  }
}

class _$AppUserModel extends AppUserModel {
  @override
  final String user;

  factory _$AppUserModel([void Function(AppUserModelBuilder)? updates]) =>
      (AppUserModelBuilder()..update(updates))._build();

  _$AppUserModel._({required this.user}) : super._();
  @override
  AppUserModel rebuild(void Function(AppUserModelBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AppUserModelBuilder toBuilder() => AppUserModelBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AppUserModel && user == other.user;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, user.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'AppUserModel',
    )..add('user', user)).toString();
  }
}

class AppUserModelBuilder
    implements Builder<AppUserModel, AppUserModelBuilder> {
  _$AppUserModel? _$v;

  String? _user;
  String? get user => _$this._user;
  set user(String? user) => _$this._user = user;

  AppUserModelBuilder();

  AppUserModelBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _user = $v.user;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AppUserModel other) {
    _$v = other as _$AppUserModel;
  }

  @override
  void update(void Function(AppUserModelBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AppUserModel build() => _build();

  _$AppUserModel _build() {
    final _$result =
        _$v ??
        _$AppUserModel._(
          user: BuiltValueNullFieldError.checkNotNull(
            user,
            r'AppUserModel',
            'user',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
