import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter_take_home_project/flutter_take_home_project.dart';
import 'package:dartz/dartz.dart';

part 'authentication_event.dart';
part 'authentication_state.dart';
part 'authentication_bloc.freezed.dart';

class AuthenticationBloc
    extends ListenableBloc<AuthenticationEvent, AuthenticationState> {
  final AuthenticationService _authenticationService;

  AppUser? get getAuthUser => state.appUserState.value;

  AuthenticationBloc(this._authenticationService)
    : super(AuthenticationState.initial()) {
    on<AuthenticationEvent>((event, emit) async {
      switch (event) {
        case Login(
          user: final user,
          password: final password,
          persist: final persist,
        ):
          emit(
            state.copyWith(appUserState: state.appUserState.copyWithLoading()),
          );

          final result = await _authenticationService.login(
            user: user,
            password: password,
            persist: persist,
          );

          add(AuthenticationEvent.loginResult(result: result));
          break;
        case LoginResult(:final result):
          emit(
            state.copyWith(
              appUserState: state.appUserState.copyWithData(data: result),
            ),
          );
          break;
        case FetchUser():
          emit(
            state.copyWith(appUserState: state.appUserState.copyWithLoading()),
          );

          final result = await _authenticationService.fetchUser();

          add(AuthenticationEvent.fetchUserResult(result: result));
          break;
        case FetchUserResult(:final result):
          emit(
            state.copyWith(
              appUserState: state.appUserState.copyWithData(data: result),
            ),
          );
          break;
        case Logout():
          emit(
            state.copyWith(loggoutState: state.loggoutState.copyWithLoading()),
          );

          final result = await _authenticationService.logout();

          add(LogoutResult(result: result));
          break;
        case LogoutResult(:final result):
          if (result.isRight()) {
            emit(state.copyWith(appUserState: AsyncData()));
          }

          emit(
            state.copyWith(
              loggoutState: state.loggoutState.copyWithData(data: result),
            ),
          );
          break;
      }
    });
  }

  void login({
    required String user,
    required String password,
    bool persist = false,
  }) {
    add(
      AuthenticationEvent.login(
        user: user,
        password: password,
        persist: persist,
      ),
    );
  }

  void fetchUser() {
    add(AuthenticationEvent.fetchUser());
  }

  void logout() {
    add(AuthenticationEvent.logout());
  }
}
