library app_user_model;

import 'dart:convert';

import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:flutter_take_home_project/flutter_take_home_project.dart';

part 'app_user_model.g.dart';

abstract class AppUserModel implements AppUser, Built<AppUserModel, AppUserModelBuilder> {

  AppUserModel._();

  factory AppUserModel([void Function(AppUserModelBuilder) updates]) = _$AppUserModel;

  static AppUserModel fromJson(String jsonString) {
    return fromMap(json.decode(jsonString));
  }

  static AppUserModel fromMap(Map<String, dynamic> map) {
    return coreSerializers.deserializeWith(AppUserModel.serializer, map)!;
  }

  static Serializer<AppUserModel> get serializer => _$appUserModelSerializer;
}