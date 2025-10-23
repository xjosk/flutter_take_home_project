part of 'authentication_bloc.dart';

@freezed
sealed class AuthenticationState with _$AuthenticationState {
  const AuthenticationState._();

  const factory AuthenticationState({
    @Default(AsyncData()) AsyncData<AppUser> appUserState,
    @Default(AsyncData()) AsyncData<Unit> loggoutState,
  }) = _AuthenticationState;

  factory AuthenticationState.initial() => AuthenticationState();
}