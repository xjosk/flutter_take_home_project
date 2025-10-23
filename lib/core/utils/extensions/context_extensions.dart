import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_take_home_project/flutter_take_home_project.dart';
import 'package:flutter/material.dart';

extension ContextExtensions on BuildContext {
  AuthenticationBloc get authenticationBloc {
    return read<AuthenticationBloc>();
  }

  AppLocalizations get appLocalizations {
    return AppLocalizations.of(this);
  }

  ThemeData get appTheme {
    return Theme.of(this);
  }

  TextTheme get textTheme {
    return appTheme.textTheme;
  }
}
