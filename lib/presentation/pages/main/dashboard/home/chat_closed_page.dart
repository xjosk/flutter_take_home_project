import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_take_home_project/flutter_take_home_project.dart';
import 'package:gap/gap.dart';

@RoutePage()
class ChatClosedPage extends StatelessWidget {
  const ChatClosedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.link_off, size: 50),
              Text(
                'La sesión ha finalizado',
                style: context.textTheme.displayLarge?.copyWith(
                  color: AppColors.primary,
                ),
                textAlign: TextAlign.center,
              ),
              Gap(24),
              ElevatedButton(
                onPressed: () {
                  context.replaceRoute(HomeRoute());
                },
                child: Text('Chatear de nuevo'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
