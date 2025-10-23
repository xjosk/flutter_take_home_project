// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pokemon_page_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PokemonPageEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PokemonPageEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PokemonPageEvent()';
}


}

/// @nodoc
class $PokemonPageEventCopyWith<$Res>  {
$PokemonPageEventCopyWith(PokemonPageEvent _, $Res Function(PokemonPageEvent) __);
}


/// Adds pattern-matching-related methods to [PokemonPageEvent].
extension PokemonPageEventPatterns on PokemonPageEvent {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _GetPokemon value)?  getPokemon,TResult Function( _PokemonResult value)?  pokemonResult,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GetPokemon() when getPokemon != null:
return getPokemon(_that);case _PokemonResult() when pokemonResult != null:
return pokemonResult(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _GetPokemon value)  getPokemon,required TResult Function( _PokemonResult value)  pokemonResult,}){
final _that = this;
switch (_that) {
case _GetPokemon():
return getPokemon(_that);case _PokemonResult():
return pokemonResult(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _GetPokemon value)?  getPokemon,TResult? Function( _PokemonResult value)?  pokemonResult,}){
final _that = this;
switch (_that) {
case _GetPokemon() when getPokemon != null:
return getPokemon(_that);case _PokemonResult() when pokemonResult != null:
return pokemonResult(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  getPokemon,TResult Function( Either<Failure, Pagination> result)?  pokemonResult,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GetPokemon() when getPokemon != null:
return getPokemon();case _PokemonResult() when pokemonResult != null:
return pokemonResult(_that.result);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  getPokemon,required TResult Function( Either<Failure, Pagination> result)  pokemonResult,}) {final _that = this;
switch (_that) {
case _GetPokemon():
return getPokemon();case _PokemonResult():
return pokemonResult(_that.result);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  getPokemon,TResult? Function( Either<Failure, Pagination> result)?  pokemonResult,}) {final _that = this;
switch (_that) {
case _GetPokemon() when getPokemon != null:
return getPokemon();case _PokemonResult() when pokemonResult != null:
return pokemonResult(_that.result);case _:
  return null;

}
}

}

/// @nodoc


class _GetPokemon implements PokemonPageEvent {
  const _GetPokemon();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetPokemon);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PokemonPageEvent.getPokemon()';
}


}




/// @nodoc


class _PokemonResult implements PokemonPageEvent {
  const _PokemonResult({required this.result});
  

 final  Either<Failure, Pagination> result;

/// Create a copy of PokemonPageEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PokemonResultCopyWith<_PokemonResult> get copyWith => __$PokemonResultCopyWithImpl<_PokemonResult>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PokemonResult&&(identical(other.result, result) || other.result == result));
}


@override
int get hashCode => Object.hash(runtimeType,result);

@override
String toString() {
  return 'PokemonPageEvent.pokemonResult(result: $result)';
}


}

/// @nodoc
abstract mixin class _$PokemonResultCopyWith<$Res> implements $PokemonPageEventCopyWith<$Res> {
  factory _$PokemonResultCopyWith(_PokemonResult value, $Res Function(_PokemonResult) _then) = __$PokemonResultCopyWithImpl;
@useResult
$Res call({
 Either<Failure, Pagination> result
});




}
/// @nodoc
class __$PokemonResultCopyWithImpl<$Res>
    implements _$PokemonResultCopyWith<$Res> {
  __$PokemonResultCopyWithImpl(this._self, this._then);

  final _PokemonResult _self;
  final $Res Function(_PokemonResult) _then;

/// Create a copy of PokemonPageEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? result = null,}) {
  return _then(_PokemonResult(
result: null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as Either<Failure, Pagination>,
  ));
}


}

/// @nodoc
mixin _$PokemonPageState {

 AsyncData<Pagination> get paginationState;
/// Create a copy of PokemonPageState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PokemonPageStateCopyWith<PokemonPageState> get copyWith => _$PokemonPageStateCopyWithImpl<PokemonPageState>(this as PokemonPageState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PokemonPageState&&(identical(other.paginationState, paginationState) || other.paginationState == paginationState));
}


@override
int get hashCode => Object.hash(runtimeType,paginationState);

@override
String toString() {
  return 'PokemonPageState(paginationState: $paginationState)';
}


}

/// @nodoc
abstract mixin class $PokemonPageStateCopyWith<$Res>  {
  factory $PokemonPageStateCopyWith(PokemonPageState value, $Res Function(PokemonPageState) _then) = _$PokemonPageStateCopyWithImpl;
@useResult
$Res call({
 AsyncData<Pagination> paginationState
});




}
/// @nodoc
class _$PokemonPageStateCopyWithImpl<$Res>
    implements $PokemonPageStateCopyWith<$Res> {
  _$PokemonPageStateCopyWithImpl(this._self, this._then);

  final PokemonPageState _self;
  final $Res Function(PokemonPageState) _then;

/// Create a copy of PokemonPageState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? paginationState = null,}) {
  return _then(_self.copyWith(
paginationState: null == paginationState ? _self.paginationState : paginationState // ignore: cast_nullable_to_non_nullable
as AsyncData<Pagination>,
  ));
}

}


/// Adds pattern-matching-related methods to [PokemonPageState].
extension PokemonPageStatePatterns on PokemonPageState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PokemonPageState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PokemonPageState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PokemonPageState value)  $default,){
final _that = this;
switch (_that) {
case _PokemonPageState():
return $default(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PokemonPageState value)?  $default,){
final _that = this;
switch (_that) {
case _PokemonPageState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AsyncData<Pagination> paginationState)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PokemonPageState() when $default != null:
return $default(_that.paginationState);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AsyncData<Pagination> paginationState)  $default,) {final _that = this;
switch (_that) {
case _PokemonPageState():
return $default(_that.paginationState);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AsyncData<Pagination> paginationState)?  $default,) {final _that = this;
switch (_that) {
case _PokemonPageState() when $default != null:
return $default(_that.paginationState);case _:
  return null;

}
}

}

/// @nodoc


class _PokemonPageState extends PokemonPageState {
  const _PokemonPageState({this.paginationState = const AsyncData()}): super._();
  

@override@JsonKey() final  AsyncData<Pagination> paginationState;

/// Create a copy of PokemonPageState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PokemonPageStateCopyWith<_PokemonPageState> get copyWith => __$PokemonPageStateCopyWithImpl<_PokemonPageState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PokemonPageState&&(identical(other.paginationState, paginationState) || other.paginationState == paginationState));
}


@override
int get hashCode => Object.hash(runtimeType,paginationState);

@override
String toString() {
  return 'PokemonPageState(paginationState: $paginationState)';
}


}

/// @nodoc
abstract mixin class _$PokemonPageStateCopyWith<$Res> implements $PokemonPageStateCopyWith<$Res> {
  factory _$PokemonPageStateCopyWith(_PokemonPageState value, $Res Function(_PokemonPageState) _then) = __$PokemonPageStateCopyWithImpl;
@override @useResult
$Res call({
 AsyncData<Pagination> paginationState
});




}
/// @nodoc
class __$PokemonPageStateCopyWithImpl<$Res>
    implements _$PokemonPageStateCopyWith<$Res> {
  __$PokemonPageStateCopyWithImpl(this._self, this._then);

  final _PokemonPageState _self;
  final $Res Function(_PokemonPageState) _then;

/// Create a copy of PokemonPageState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? paginationState = null,}) {
  return _then(_PokemonPageState(
paginationState: null == paginationState ? _self.paginationState : paginationState // ignore: cast_nullable_to_non_nullable
as AsyncData<Pagination>,
  ));
}


}

// dart format on
