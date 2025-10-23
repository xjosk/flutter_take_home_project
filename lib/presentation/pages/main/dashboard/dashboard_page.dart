import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_take_home_project/flutter_take_home_project.dart';

@RoutePage()
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AutoTabsScaffold(
      routes: [HomeShellRouter(), PokemonRoute()],
      bottomNavigationBuilder: (context, tabsRouter) {
        return AppNavbar(tabsRouter: tabsRouter,);
      },
    );
  }
}
