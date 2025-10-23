part of 'authentication_bloc.dart';

@freezed
sealed class AuthenticationEvent with _$AuthenticationEvent {
  const factory AuthenticationEvent.login({
    required String user,
    required String password,
    required bool persist,
  }) = Login;
  const factory AuthenticationEvent.loginResult({
    required Either<Failure, AppUser> result,
  }) = LoginResult;
  const factory AuthenticationEvent.fetchUser() =
      FetchUser;
  const factory AuthenticationEvent.fetchUserResult({
    required Either<Failure, AppUser> result,
  }) = FetchUserResult;
  const factory AuthenticationEvent.logout() = Logout;
  const factory AuthenticationEvent.logoutResult({
    required Either<Failure, Unit> result,
  }) = LogoutResult;
}
