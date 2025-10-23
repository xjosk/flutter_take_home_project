import 'package:built_collection/built_collection.dart';
import 'package:flutter_take_home_project/flutter_take_home_project.dart';

abstract class Pagination {
  int get count;
  String? get next;
  String? get previous;

  BuiltList<Pokemon> get results;
}
