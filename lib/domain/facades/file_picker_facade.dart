import 'package:dartz/dartz.dart';
import 'package:flutter_take_home_project/flutter_take_home_project.dart';
import 'package:image_picker/image_picker.dart';

abstract class FilePickerFacade {
  Future<Either<Failure, XFile>> pickImage();
  Future<Either<Failure, XFile>> persist(XFile file);
}
