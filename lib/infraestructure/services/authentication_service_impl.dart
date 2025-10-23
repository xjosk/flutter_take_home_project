// import 'dart:convert';

import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_take_home_project/flutter_take_home_project.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: AuthenticationService)
class AuthenticationServiceImpl extends HttpWrapper
    implements AuthenticationService {
  final FlutterSecureStorage _storage;

  const AuthenticationServiceImpl({
    required super.httpClient,
    required super.logger,
    required FlutterSecureStorage storage,
  }) : _storage = storage;

  @override
  Future<Either<Failure, AppUser>> fetchUser() async {
    final token = await _storage.read(key: StorageKeys.AUTH_TOKEN_KEY);

    if (token != null) {
      await Future.delayed(const Duration(milliseconds: 600));

      return right(AppUserModel((p0) => p0..user = 'admin'));

      // return simpleHttpWrapper(
      //   url: Uri.parse(ApiConstants.user('me')),
      //   onSuccessResponse: (response) async {
      //     final json = jsonDecode(response.body);

      //     return right(AppUserModel.fromMap(json));
      //   },
      //   onFailureResponse: (failure, response) async {
      //     _removeSession();
      //     return left(failure);
      //   },
      // );
    }

    return left(UnauthorizedFailure());
  }

  @override
  Future<Either<Failure, AppUser>> login({
    required String user,
    required String password,
    required bool persist,
  }) async {
    return simpleHttpWrapper(
      method: 'POST',
      url: Uri.parse(ApiConstants.login()),
      onRequest: (request) async =>
          request..body = jsonEncode({'user': user, 'password': password}),
      onSuccessResponse: (response) async {
        final json = jsonDecode(response.body);

        if (persist) {
          await _storage.write(
            key: StorageKeys.AUTH_TOKEN_KEY,
            value: json['token'],
          );
        }

        return right(AppUserModel.fromMap(json));
      },
    );
  }

  @override
  Future<Either<Failure, Unit>> logout() async {
    _removeSession();
    return right(unit);
  }

  Future<void> _removeSession() async {
    await _storage.delete(key: StorageKeys.AUTH_TOKEN_KEY);
  }
}
