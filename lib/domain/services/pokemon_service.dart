import 'package:dartz/dartz.dart';
import 'package:flutter_take_home_project/flutter_take_home_project.dart';

abstract class PokemonService {
  Future<Either<Failure, Pagination>> getPokemon({required int offset});
}
