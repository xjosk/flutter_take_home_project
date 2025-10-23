import 'package:flutter/material.dart';
import 'package:flutter_take_home_project/flutter_take_home_project.dart';

class AuthenticationHandler extends StatefulWidget {
  const AuthenticationHandler({
    super.key,
    required this.authenticationBloc,
    this.onLogout,
    this.onLogin,
    required this.child,
  });

  final AuthenticationBloc authenticationBloc;
  final void Function()? onLogout;
  final void Function()? onLogin;
  final Widget child;

  @override
  State<AuthenticationHandler> createState() => _AuthenticationHandlerState();
}

class _AuthenticationHandlerState extends State<AuthenticationHandler> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await Future.delayed(Duration(milliseconds: 500));
      widget.authenticationBloc.fetchUser();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocEventListener<AuthenticationBloc, AuthenticationEvent>(
      waitAFrame: true,
      onEvent: (_, event) {
        event.whenOrNull(
          logoutResult: (result) {
            if (result.isRight()) {
              widget.onLogout?.call();
            }
          },
          loginResult: (result) async {
            if (result.isRight()) {
              widget.onLogin?.call();
            }
          },
        );
      },
      child: widget.child,
    );
  }
}
