import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:flutter_take_home_project/flutter_take_home_project.dart';
import 'package:image_picker/image_picker.dart';
import 'package:injectable/injectable.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;

@LazySingleton(as: FilePickerFacade)
class FilePickerFacadeImpl implements FilePickerFacade {
  final ImagePicker _imagePicker;

  const FilePickerFacadeImpl(this._imagePicker);

  @override
  Future<Either<Failure, XFile>> pickImage() async {
    try {
      final pickedFile = await _imagePicker.pickImage(
        source: ImageSource.gallery,
      );

      if (pickedFile == null) {
        return left(UnknownFailure(message: "No image selected"));
      }

      return right(pickedFile);
    } catch (e) {
      return left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, XFile>> persist(XFile file) async {
    try {
      final appDocDir = await getApplicationDocumentsDirectory();

      final folder = Directory(path.join(appDocDir.path, 'ChatFiles'));
      if (!(await folder.exists())) {
        await folder.create(recursive: true);
      }

      final fileName = path.basename(file.path);
      final savedPath = path.join(folder.path, fileName);

      final savedFile = await File(file.path).copy(savedPath);

      return right(XFile(savedFile.path));
    } catch (e) {
      return left(UnknownFailure(message: e.toString()));
    }
  }
}
