import 'package:auto_route/auto_route.dart';
import 'package:flutter_take_home_project/flutter_take_home_project.dart';

class AuthenticationGuard extends AutoRouteGuard {
  final AuthenticationBloc authenticationBloc;
  final void Function()? onUnauthorized;

  const AuthenticationGuard({
    required this.authenticationBloc,
    this.onUnauthorized,
  });

  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) async {
    await Future.delayed(const Duration(milliseconds: 300));

    if (authenticationBloc.state.appUserState.loading) {
      return onNavigation(resolver, router);
    }

    final appUser = authenticationBloc.getAuthUser;

    if (appUser != null) {
      return resolver.next(true);
    }

    resolver.next(false);
    return onUnauthorized?.call();
  }
}
