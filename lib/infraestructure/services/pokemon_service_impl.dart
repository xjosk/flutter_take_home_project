import 'dart:convert';
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:flutter_take_home_project/flutter_take_home_project.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: PokemonService)
class PokemonServiceImpl extends HttpWrapper implements PokemonService {
  PokemonServiceImpl({required super.httpClient, required super.logger});

  @override
  Future<Either<Failure, Pagination>> getPokemon({required int offset}) {
    return simpleHttpWrapper(
      onRequest: (request) async {
        return request..headers[HttpHeaders.contentTypeHeader] = 'application/json';
      },
      url: Uri.parse(ApiConstants.pokemon()).replace(
        queryParameters: {'limit': 10.toString(), 'offset': offset.toString()},
      ),
      onSuccessResponse: (response) async {
        final json = jsonDecode(response.body);

        return right(PaginationModel.fromMap(json));
      },
    );
  }
}
