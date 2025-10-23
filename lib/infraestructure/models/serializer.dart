library core_serializers;

import 'package:built_collection/built_collection.dart';
import 'package:built_value/serializer.dart';
import 'package:built_value/standard_json_plugin.dart';
import 'package:built_value/iso_8601_date_time_serializer.dart';

import 'models.dart';

part 'serializer.g.dart';

@SerializersFor([AppUserModel, PokemonModel, PaginationModel])
final Serializers coreSerializers =
    (_$coreSerializers.toBuilder()
          ..addPlugin(StandardJsonPlugin())
          ..add(Iso8601DateTimeSerializer()))
        .build();
