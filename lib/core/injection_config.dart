import 'package:firebase_ai/firebase_ai.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:http/http.dart';
import 'package:image_picker/image_picker.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter_take_home_project/flutter_take_home_project.dart';
import 'injection_config.config.dart';

final getIt = GetIt.instance;

@InjectableInit(
  initializerName: r'$initGetIt',
  preferRelativeImports: true,
  asExtension: false,
)
Future<void> configureDependencies() async {
  final chatMessageBox = await Hive.openBox<ChatMessageHiveModel>(
    'chatMessages',
  );

  final secureStorae = FlutterSecureStorage();

  getIt.registerSingleton(chatMessageBox);
  getIt.registerSingleton(ImagePicker());
  getIt.registerSingleton(FirebaseAI.googleAI());
  getIt.registerSingleton(secureStorae);
  getIt.registerSingleton(Client());
  getIt.registerSingleton(appLogger);

  $initGetIt(getIt);
}
