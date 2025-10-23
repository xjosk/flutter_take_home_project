import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_take_home_project/flutter_take_home_project.dart';
import 'package:flutter/material.dart';

class MainWidget extends StatefulWidget {
  const MainWidget({super.key});

  @override
  State<MainWidget> createState() => _MainWidgetState();
}

class _MainWidgetState extends State<MainWidget> {
  late final AuthenticationBloc _authenticationBloc;
  late final AppRouter _appRouter;

  @override
  void initState() {
    _authenticationBloc = AuthenticationBloc(getIt());
    _appRouter = AppRouter(
      authenticationGuard: AuthenticationGuard(
        authenticationBloc: _authenticationBloc,
        onUnauthorized: () {
          _appRouter.replace(LoginRoute());
        },
      ),
      authenticationBloc: _authenticationBloc,
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => _authenticationBloc),
      ],
      child: Builder(
        builder: (context) {
          return AuthenticationHandler(
            authenticationBloc: context.authenticationBloc,
            onLogout: () {
              _appRouter.replaceAll([LoginRoute()]);
            },
            onLogin: () {
              _appRouter.replace(MainRoute());
            },
            child: MaterialApp.router(
              debugShowCheckedModeBanner: false,
              title: 'Flutter Take Home Project',
              theme: getAppTheme(),
              routerDelegate: _appRouter.delegate(
                navigatorObservers: () => [AutoRouteObserver()],
              ),
              routeInformationParser: _appRouter.defaultRouteParser(),
              supportedLocales: AppLocalizations.delegate.supportedLocales,
              localizationsDelegates: const [AppLocalizations.delegate],
            ),
          );
        },
      ),
    );
  }
}
