// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'authentication_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AuthenticationEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthenticationEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthenticationEvent()';
}


}

/// @nodoc
class $AuthenticationEventCopyWith<$Res>  {
$AuthenticationEventCopyWith(AuthenticationEvent _, $Res Function(AuthenticationEvent) __);
}


/// Adds pattern-matching-related methods to [AuthenticationEvent].
extension AuthenticationEventPatterns on AuthenticationEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Login value)?  login,TResult Function( LoginResult value)?  loginResult,TResult Function( FetchUser value)?  fetchUser,TResult Function( FetchUserResult value)?  fetchUserResult,TResult Function( Logout value)?  logout,TResult Function( LogoutResult value)?  logoutResult,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Login() when login != null:
return login(_that);case LoginResult() when loginResult != null:
return loginResult(_that);case FetchUser() when fetchUser != null:
return fetchUser(_that);case FetchUserResult() when fetchUserResult != null:
return fetchUserResult(_that);case Logout() when logout != null:
return logout(_that);case LogoutResult() when logoutResult != null:
return logoutResult(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Login value)  login,required TResult Function( LoginResult value)  loginResult,required TResult Function( FetchUser value)  fetchUser,required TResult Function( FetchUserResult value)  fetchUserResult,required TResult Function( Logout value)  logout,required TResult Function( LogoutResult value)  logoutResult,}){
final _that = this;
switch (_that) {
case Login():
return login(_that);case LoginResult():
return loginResult(_that);case FetchUser():
return fetchUser(_that);case FetchUserResult():
return fetchUserResult(_that);case Logout():
return logout(_that);case LogoutResult():
return logoutResult(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Login value)?  login,TResult? Function( LoginResult value)?  loginResult,TResult? Function( FetchUser value)?  fetchUser,TResult? Function( FetchUserResult value)?  fetchUserResult,TResult? Function( Logout value)?  logout,TResult? Function( LogoutResult value)?  logoutResult,}){
final _that = this;
switch (_that) {
case Login() when login != null:
return login(_that);case LoginResult() when loginResult != null:
return loginResult(_that);case FetchUser() when fetchUser != null:
return fetchUser(_that);case FetchUserResult() when fetchUserResult != null:
return fetchUserResult(_that);case Logout() when logout != null:
return logout(_that);case LogoutResult() when logoutResult != null:
return logoutResult(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String user,  String password,  bool persist)?  login,TResult Function( Either<Failure, AppUser> result)?  loginResult,TResult Function()?  fetchUser,TResult Function( Either<Failure, AppUser> result)?  fetchUserResult,TResult Function()?  logout,TResult Function( Either<Failure, Unit> result)?  logoutResult,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Login() when login != null:
return login(_that.user,_that.password,_that.persist);case LoginResult() when loginResult != null:
return loginResult(_that.result);case FetchUser() when fetchUser != null:
return fetchUser();case FetchUserResult() when fetchUserResult != null:
return fetchUserResult(_that.result);case Logout() when logout != null:
return logout();case LogoutResult() when logoutResult != null:
return logoutResult(_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String user,  String password,  bool persist)  login,required TResult Function( Either<Failure, AppUser> result)  loginResult,required TResult Function()  fetchUser,required TResult Function( Either<Failure, AppUser> result)  fetchUserResult,required TResult Function()  logout,required TResult Function( Either<Failure, Unit> result)  logoutResult,}) {final _that = this;
switch (_that) {
case Login():
return login(_that.user,_that.password,_that.persist);case LoginResult():
return loginResult(_that.result);case FetchUser():
return fetchUser();case FetchUserResult():
return fetchUserResult(_that.result);case Logout():
return logout();case LogoutResult():
return logoutResult(_that.result);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String user,  String password,  bool persist)?  login,TResult? Function( Either<Failure, AppUser> result)?  loginResult,TResult? Function()?  fetchUser,TResult? Function( Either<Failure, AppUser> result)?  fetchUserResult,TResult? Function()?  logout,TResult? Function( Either<Failure, Unit> result)?  logoutResult,}) {final _that = this;
switch (_that) {
case Login() when login != null:
return login(_that.user,_that.password,_that.persist);case LoginResult() when loginResult != null:
return loginResult(_that.result);case FetchUser() when fetchUser != null:
return fetchUser();case FetchUserResult() when fetchUserResult != null:
return fetchUserResult(_that.result);case Logout() when logout != null:
return logout();case LogoutResult() when logoutResult != null:
return logoutResult(_that.result);case _:
  return null;

}
}

}

/// @nodoc


class Login implements AuthenticationEvent {
  const Login({required this.user, required this.password, required this.persist});
  

 final  String user;
 final  String password;
 final  bool persist;

/// Create a copy of AuthenticationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginCopyWith<Login> get copyWith => _$LoginCopyWithImpl<Login>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Login&&(identical(other.user, user) || other.user == user)&&(identical(other.password, password) || other.password == password)&&(identical(other.persist, persist) || other.persist == persist));
}


@override
int get hashCode => Object.hash(runtimeType,user,password,persist);

@override
String toString() {
  return 'AuthenticationEvent.login(user: $user, password: $password, persist: $persist)';
}


}

/// @nodoc
abstract mixin class $LoginCopyWith<$Res> implements $AuthenticationEventCopyWith<$Res> {
  factory $LoginCopyWith(Login value, $Res Function(Login) _then) = _$LoginCopyWithImpl;
@useResult
$Res call({
 String user, String password, bool persist
});




}
/// @nodoc
class _$LoginCopyWithImpl<$Res>
    implements $LoginCopyWith<$Res> {
  _$LoginCopyWithImpl(this._self, this._then);

  final Login _self;
  final $Res Function(Login) _then;

/// Create a copy of AuthenticationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? user = null,Object? password = null,Object? persist = null,}) {
  return _then(Login(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,persist: null == persist ? _self.persist : persist // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class LoginResult implements AuthenticationEvent {
  const LoginResult({required this.result});
  

 final  Either<Failure, AppUser> result;

/// Create a copy of AuthenticationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginResultCopyWith<LoginResult> get copyWith => _$LoginResultCopyWithImpl<LoginResult>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginResult&&(identical(other.result, result) || other.result == result));
}


@override
int get hashCode => Object.hash(runtimeType,result);

@override
String toString() {
  return 'AuthenticationEvent.loginResult(result: $result)';
}


}

/// @nodoc
abstract mixin class $LoginResultCopyWith<$Res> implements $AuthenticationEventCopyWith<$Res> {
  factory $LoginResultCopyWith(LoginResult value, $Res Function(LoginResult) _then) = _$LoginResultCopyWithImpl;
@useResult
$Res call({
 Either<Failure, AppUser> result
});




}
/// @nodoc
class _$LoginResultCopyWithImpl<$Res>
    implements $LoginResultCopyWith<$Res> {
  _$LoginResultCopyWithImpl(this._self, this._then);

  final LoginResult _self;
  final $Res Function(LoginResult) _then;

/// Create a copy of AuthenticationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? result = null,}) {
  return _then(LoginResult(
result: null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as Either<Failure, AppUser>,
  ));
}


}

/// @nodoc


class FetchUser implements AuthenticationEvent {
  const FetchUser();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FetchUser);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthenticationEvent.fetchUser()';
}


}




/// @nodoc


class FetchUserResult implements AuthenticationEvent {
  const FetchUserResult({required this.result});
  

 final  Either<Failure, AppUser> result;

/// Create a copy of AuthenticationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FetchUserResultCopyWith<FetchUserResult> get copyWith => _$FetchUserResultCopyWithImpl<FetchUserResult>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FetchUserResult&&(identical(other.result, result) || other.result == result));
}


@override
int get hashCode => Object.hash(runtimeType,result);

@override
String toString() {
  return 'AuthenticationEvent.fetchUserResult(result: $result)';
}


}

/// @nodoc
abstract mixin class $FetchUserResultCopyWith<$Res> implements $AuthenticationEventCopyWith<$Res> {
  factory $FetchUserResultCopyWith(FetchUserResult value, $Res Function(FetchUserResult) _then) = _$FetchUserResultCopyWithImpl;
@useResult
$Res call({
 Either<Failure, AppUser> result
});




}
/// @nodoc
class _$FetchUserResultCopyWithImpl<$Res>
    implements $FetchUserResultCopyWith<$Res> {
  _$FetchUserResultCopyWithImpl(this._self, this._then);

  final FetchUserResult _self;
  final $Res Function(FetchUserResult) _then;

/// Create a copy of AuthenticationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? result = null,}) {
  return _then(FetchUserResult(
result: null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as Either<Failure, AppUser>,
  ));
}


}

/// @nodoc


class Logout implements AuthenticationEvent {
  const Logout();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Logout);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthenticationEvent.logout()';
}


}




/// @nodoc


class LogoutResult implements AuthenticationEvent {
  const LogoutResult({required this.result});
  

 final  Either<Failure, Unit> result;

/// Create a copy of AuthenticationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LogoutResultCopyWith<LogoutResult> get copyWith => _$LogoutResultCopyWithImpl<LogoutResult>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LogoutResult&&(identical(other.result, result) || other.result == result));
}


@override
int get hashCode => Object.hash(runtimeType,result);

@override
String toString() {
  return 'AuthenticationEvent.logoutResult(result: $result)';
}


}

/// @nodoc
abstract mixin class $LogoutResultCopyWith<$Res> implements $AuthenticationEventCopyWith<$Res> {
  factory $LogoutResultCopyWith(LogoutResult value, $Res Function(LogoutResult) _then) = _$LogoutResultCopyWithImpl;
@useResult
$Res call({
 Either<Failure, Unit> result
});




}
/// @nodoc
class _$LogoutResultCopyWithImpl<$Res>
    implements $LogoutResultCopyWith<$Res> {
  _$LogoutResultCopyWithImpl(this._self, this._then);

  final LogoutResult _self;
  final $Res Function(LogoutResult) _then;

/// Create a copy of AuthenticationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? result = null,}) {
  return _then(LogoutResult(
result: null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as Either<Failure, Unit>,
  ));
}


}

/// @nodoc
mixin _$AuthenticationState {

 AsyncData<AppUser> get appUserState; AsyncData<Unit> get loggoutState;
/// Create a copy of AuthenticationState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthenticationStateCopyWith<AuthenticationState> get copyWith => _$AuthenticationStateCopyWithImpl<AuthenticationState>(this as AuthenticationState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthenticationState&&(identical(other.appUserState, appUserState) || other.appUserState == appUserState)&&(identical(other.loggoutState, loggoutState) || other.loggoutState == loggoutState));
}


@override
int get hashCode => Object.hash(runtimeType,appUserState,loggoutState);

@override
String toString() {
  return 'AuthenticationState(appUserState: $appUserState, loggoutState: $loggoutState)';
}


}

/// @nodoc
abstract mixin class $AuthenticationStateCopyWith<$Res>  {
  factory $AuthenticationStateCopyWith(AuthenticationState value, $Res Function(AuthenticationState) _then) = _$AuthenticationStateCopyWithImpl;
@useResult
$Res call({
 AsyncData<AppUser> appUserState, AsyncData<Unit> loggoutState
});




}
/// @nodoc
class _$AuthenticationStateCopyWithImpl<$Res>
    implements $AuthenticationStateCopyWith<$Res> {
  _$AuthenticationStateCopyWithImpl(this._self, this._then);

  final AuthenticationState _self;
  final $Res Function(AuthenticationState) _then;

/// Create a copy of AuthenticationState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? appUserState = null,Object? loggoutState = null,}) {
  return _then(_self.copyWith(
appUserState: null == appUserState ? _self.appUserState : appUserState // ignore: cast_nullable_to_non_nullable
as AsyncData<AppUser>,loggoutState: null == loggoutState ? _self.loggoutState : loggoutState // ignore: cast_nullable_to_non_nullable
as AsyncData<Unit>,
  ));
}

}


/// Adds pattern-matching-related methods to [AuthenticationState].
extension AuthenticationStatePatterns on AuthenticationState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthenticationState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthenticationState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthenticationState value)  $default,){
final _that = this;
switch (_that) {
case _AuthenticationState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthenticationState value)?  $default,){
final _that = this;
switch (_that) {
case _AuthenticationState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AsyncData<AppUser> appUserState,  AsyncData<Unit> loggoutState)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthenticationState() when $default != null:
return $default(_that.appUserState,_that.loggoutState);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AsyncData<AppUser> appUserState,  AsyncData<Unit> loggoutState)  $default,) {final _that = this;
switch (_that) {
case _AuthenticationState():
return $default(_that.appUserState,_that.loggoutState);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AsyncData<AppUser> appUserState,  AsyncData<Unit> loggoutState)?  $default,) {final _that = this;
switch (_that) {
case _AuthenticationState() when $default != null:
return $default(_that.appUserState,_that.loggoutState);case _:
  return null;

}
}

}

/// @nodoc


class _AuthenticationState extends AuthenticationState {
  const _AuthenticationState({this.appUserState = const AsyncData(), this.loggoutState = const AsyncData()}): super._();
  

@override@JsonKey() final  AsyncData<AppUser> appUserState;
@override@JsonKey() final  AsyncData<Unit> loggoutState;

/// Create a copy of AuthenticationState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthenticationStateCopyWith<_AuthenticationState> get copyWith => __$AuthenticationStateCopyWithImpl<_AuthenticationState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthenticationState&&(identical(other.appUserState, appUserState) || other.appUserState == appUserState)&&(identical(other.loggoutState, loggoutState) || other.loggoutState == loggoutState));
}


@override
int get hashCode => Object.hash(runtimeType,appUserState,loggoutState);

@override
String toString() {
  return 'AuthenticationState(appUserState: $appUserState, loggoutState: $loggoutState)';
}


}

/// @nodoc
abstract mixin class _$AuthenticationStateCopyWith<$Res> implements $AuthenticationStateCopyWith<$Res> {
  factory _$AuthenticationStateCopyWith(_AuthenticationState value, $Res Function(_AuthenticationState) _then) = __$AuthenticationStateCopyWithImpl;
@override @useResult
$Res call({
 AsyncData<AppUser> appUserState, AsyncData<Unit> loggoutState
});




}
/// @nodoc
class __$AuthenticationStateCopyWithImpl<$Res>
    implements _$AuthenticationStateCopyWith<$Res> {
  __$AuthenticationStateCopyWithImpl(this._self, this._then);

  final _AuthenticationState _self;
  final $Res Function(_AuthenticationState) _then;

/// Create a copy of AuthenticationState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? appUserState = null,Object? loggoutState = null,}) {
  return _then(_AuthenticationState(
appUserState: null == appUserState ? _self.appUserState : appUserState // ignore: cast_nullable_to_non_nullable
as AsyncData<AppUser>,loggoutState: null == loggoutState ? _self.loggoutState : loggoutState // ignore: cast_nullable_to_non_nullable
as AsyncData<Unit>,
  ));
}


}

// dart format on
