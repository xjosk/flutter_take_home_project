import 'package:auto_route/auto_route.dart';
import 'package:flutter_take_home_project/flutter_take_home_project.dart';
export 'routes.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  final AuthenticationBloc authenticationBloc;
  final AuthenticationGuard authenticationGuard;

  AppRouter({
    required this.authenticationBloc,
    required this.authenticationGuard,
  });

  @override
  RouteType get defaultRouteType => const RouteType.material();

  @override
  List<AutoRoute> get routes => [
    AutoRoute(path: '/splash', page: SplashRoute.page, initial: true),
    AutoRoute(path: '/login', page: LoginRoute.page),
    AutoRoute(
      path: '/main',
      page: MainRoute.page,
      guards: [authenticationGuard],
      children: [
        AutoRoute(
          path: 'dashboard',
          page: DashboardRoute.page,
          initial: true,
          children: [
            AutoRoute(
              path: 'home',
              page: HomeShellRouter.page,
              children: [
                AutoRoute(page: HomeRoute.page, initial: true),
                AutoRoute(path: 'closed-chat', page: ChatClosedRoute.page),
              ],
            ),
            AutoRoute(path: 'pokemon', page: PokemonRoute.page),
          ],
        ),
      ],
    ),
  ];
}

@RoutePage(name: 'HomeShellRouter')
class HomeShellPageRouter extends AutoRouter {
  const HomeShellPageRouter({super.key});
}
