import 'package:flutter_take_home_project/flutter_take_home_project.dart';

class ApiConstants {
  ApiConstants._();

  static apiPrefix([int version = 1]) => '${EnvironmentConfig.pokemon_url}/v$version';

  static String login() => EnvironmentConfig.api_url;
  static String user([String? id]) =>
      '${EnvironmentConfig.api_url}/user/${id != null ? '/$id' : ''}';
  static String pokemon() => '${apiPrefix(2)}/pokemon';
}
