library pagination_model;

import 'dart:convert';

import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:flutter_take_home_project/flutter_take_home_project.dart';

part 'pagination_model.g.dart';

abstract class PaginationModel
    implements Pagination, Built<PaginationModel, PaginationModelBuilder> {
  PaginationModel._();

  @override
  BuiltList<PokemonModel> get results;

  factory PaginationModel([void Function(PaginationModelBuilder) updates]) =
      _$PaginationModel;

  static PaginationModel fromJson(String jsonString) {
    return fromMap(json.decode(jsonString));
  }

  static PaginationModel fromMap(Map<String, dynamic> map) {
    return coreSerializers.deserializeWith(PaginationModel.serializer, map)!;
  }

  static Serializer<PaginationModel> get serializer =>
      _$paginationModelSerializer;
}
