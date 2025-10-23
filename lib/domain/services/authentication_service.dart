import 'package:flutter_take_home_project/flutter_take_home_project.dart';
import 'package:dartz/dartz.dart';

abstract class AuthenticationService {
  Future<Either<Failure, AppUser>> login({
    required String user,
    required String password,
    required bool persist,
  });
  Future<Either<Failure, AppUser>> fetchUser();
  Future<Either<Failure, Unit>> logout();
}
