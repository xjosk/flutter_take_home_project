import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_take_home_project/flutter_take_home_project.dart';

class AppNavbar extends StatefulWidget {
  const AppNavbar({super.key, required this.tabsRouter});

  final TabsRouter tabsRouter;

  @override
  State<AppNavbar> createState() => _AppNavbarState();
}

class _AppNavbarState extends State<AppNavbar> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey)),
      ),
      child: SafeArea(
        child: Row(
          children: [
            _buildNavButton(icon: Icons.chat, name: 'Chat', index: 0),
            _buildNavButton(
              icon: Icons.content_copy,
              name: 'Pokemon',
              index: 1,
            ),
            _buildNavButton(icon: Icons.logout, name: 'Cerrar sesión'),
          ],
        ),
      ),
    );
  }

  Widget _buildNavButton({
    required IconData icon,
    required String name,
    int? index,
  }) {
    final selected = widget.tabsRouter.activeIndex == index;
    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            if (index == null) {
              context.authenticationBloc.logout();
              return;
            }
            widget.tabsRouter.setActiveIndex(index);
          },
          child: Column(
            spacing: 4,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 20,
                color: selected ? AppColors.primary : Colors.black,
              ),
              Text(
                name,
                style: context.textTheme.bodyMedium?.copyWith(
                  color: selected ? AppColors.primary : Colors.black,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
