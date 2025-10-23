import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_take_home_project/flutter_take_home_project.dart';
import 'package:gap/gap.dart';

@RoutePage()
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _userController = TextEditingController();
  final _passwordController = TextEditingController();
  final _persistSession = ValueNotifier(false);

  bool get _canSubmit =>
      _userController.text.trim().isNotEmpty &&
      _passwordController.text.trim().isNotEmpty;

  @override
  Widget build(BuildContext context) {
    return BlocEventListener<AuthenticationBloc, AuthenticationEvent>(
      onEvent: (context, event) {
        event.whenOrNull(
          loginResult: (result) {
            result.leftMap((failure) {
              showAppToast(
                context: context,
                message: failure.message,
                type: ToastType.failure,
              );
            });
          },
        );
      },
      child: Scaffold(
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 60),
          child: Column(
            children: [
              SizedBox(
                height: 350,
                width: 250,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: Assets.graphics.images.robot.image(
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      right: 0,
                      left: 0,
                      bottom: 20,
                      child: Text(
                        'StudyBot',
                        style: context.textTheme.displayLarge?.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w900,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
              _buildTextField(label: 'Usuario', controller: _userController),
              Gap(12),
              _buildTextField(
                label: 'Contraseña',
                controller: _passwordController,
              ),
              Gap(24),
              ValueListenableBuilder(
                valueListenable: _persistSession,
                builder: (context, persist, child) {
                  return CheckboxListTile(
                    value: persist,
                    onChanged: (value) {
                      _persistSession.value = value ?? false;
                    },
                    title: Text('Mantener sesión'),
                  );
                },
              ),
              Gap(16),
              ListenableBuilder(
                listenable: Listenable.merge([
                  _userController,
                  _passwordController,
                ]),
                builder: (context, child) {
                  return BlocBuilder<AuthenticationBloc, AuthenticationState>(
                    builder: (context, state) {
                      return ElevatedButton(
                        onPressed: _canSubmit
                            ? () {
                                context.authenticationBloc.login(
                                  user: _userController.text,
                                  password: _passwordController.text,
                                  persist: _persistSession.value
                                );
                              }
                            : null,
                        child: state.appUserState.loading
                            ? Center(child: CircularProgressIndicator(color: Colors.white,))
                            : Text('¡Ingresar!'),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({String? label, TextEditingController? controller}) {
    final textField = TextField(controller: controller);

    if (label != null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8,
        children: [Text(label), textField],
      );
    }

    return textField;
  }
}
