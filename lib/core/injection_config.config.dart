// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:firebase_ai/firebase_ai.dart' as _i187;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:http/http.dart' as _i519;
import 'package:image_picker/image_picker.dart' as _i183;
import 'package:injectable/injectable.dart' as _i526;
import 'package:logger/logger.dart' as _i974;

import '../flutter_take_home_project.dart' as _i791;
import '../infraestructure/facades/ai_model_facade_impl.dart' as _i25;
import '../infraestructure/facades/file_picker_facade_impl.dart' as _i133;
import '../infraestructure/services/authentication_service_impl.dart' as _i931;
import '../infraestructure/services/pokemon_service_impl.dart' as _i869;
import 'utils/http/http_client.dart' as _i15;

// initializes the registration of main-scope dependencies inside of GetIt
_i174.GetIt $initGetIt(
  _i174.GetIt getIt, {
  String? environment,
  _i526.EnvironmentFilter? environmentFilter,
}) {
  final gh = _i526.GetItHelper(getIt, environment, environmentFilter);
  gh.lazySingleton<_i791.FilePickerFacade>(
    () => _i133.FilePickerFacadeImpl(gh<_i183.ImagePicker>()),
  );
  gh.lazySingleton<_i791.AiModelFacade>(
    () => _i25.AiModelFacadeImpl(gh<_i187.FirebaseAI>()),
  );
  gh.singleton<_i15.HttpClient>(
    () => _i15.HttpClient(gh<_i558.FlutterSecureStorage>(), gh<_i519.Client>()),
  );
  gh.lazySingleton<_i791.PokemonService>(
    () => _i869.PokemonServiceImpl(
      httpClient: gh<_i791.HttpClient>(),
      logger: gh<_i974.Logger>(),
    ),
  );
  gh.lazySingleton<_i791.AuthenticationService>(
    () => _i931.AuthenticationServiceImpl(
      httpClient: gh<_i791.HttpClient>(),
      logger: gh<_i974.Logger>(),
      storage: gh<_i558.FlutterSecureStorage>(),
    ),
  );
  return getIt;
}
