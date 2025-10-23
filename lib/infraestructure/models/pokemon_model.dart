library pokemon_model;

import 'dart:convert';
import 'dart:math';

import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:flutter/material.dart' hide Builder;
import 'package:flutter_take_home_project/flutter_take_home_project.dart';

part 'pokemon_model.g.dart';

abstract class PokemonModel
    implements Pokemon, Built<PokemonModel, PokemonModelBuilder> {
  PokemonModel._();

  factory PokemonModel([void Function(PokemonModelBuilder) updates]) =
      _$PokemonModel;

  static PokemonModel fromJson(String jsonString) {
    return fromMap(json.decode(jsonString));
  }

  static PokemonModel fromMap(Map<String, dynamic> map) {
    return coreSerializers.deserializeWith(PokemonModel.serializer, map)!;
  }

  @BuiltValueSerializer(custom: true)
  static Serializer<PokemonModel> get serializer => _PokemonModelSerializer();
}

class _PokemonModelSerializer implements StructuredSerializer<PokemonModel> {
  final _random = Random();

  @override
  final Iterable<Type> types = const [PokemonModel, _$PokemonModel];
  @override
  final String wireName = 'PokemonModel';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    PokemonModel object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[
      'name',
      serializers.serialize(object.name, specifiedType: const FullType(String)),
      'url',
      serializers.serialize(object.url, specifiedType: const FullType(String)),
    ];

    return result;
  }

  @override
  PokemonModel deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PokemonModelBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'name':
          result.name =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )!
                  as String;
          break;
        case 'url':
          result.url =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )!
                  as String;
          break;
      }
    }

    final splitUrl = result.url!.split('/');
    final image =
        'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/${splitUrl[splitUrl.length - 2]}.png';

    result.image = image;

    result.backgroundColor = Color.fromARGB(
      _random.nextInt(255) + 128,
      _random.nextInt(255),
      _random.nextInt(255),
      _random.nextInt(255),
    );

    return result.build();
  }
}
