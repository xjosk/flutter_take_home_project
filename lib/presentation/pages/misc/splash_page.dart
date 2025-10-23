import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_take_home_project/flutter_take_home_project.dart';

@RoutePage()
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  Widget build(BuildContext context) {
    return BlocEventListener<AuthenticationBloc, AuthenticationEvent>(
      onEvent: (context, event) {
        event.whenOrNull(
          fetchUserResult: (result) async {
            context.replaceRoute(MainRoute());
          },
        );
      },
      child: Scaffold(
        backgroundColor: AppColors.rayleigh7,
        body: SizedBox.expand(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Assets.graphics.images.robot.image(),
              Text(
                'StudyBot',
                style: context.textTheme.displayLarge?.copyWith(
                  color: Colors.white,
                ),
              ),
              Text(
                '¡Aprende inteligentemente!',
                style: context.textTheme.titleSmall?.copyWith(
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
