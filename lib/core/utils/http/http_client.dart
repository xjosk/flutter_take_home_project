import 'dart:io';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_take_home_project/flutter_take_home_project.dart';
import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';

@Singleton()
class HttpClient extends http.BaseClient {
  final http.Client _client;
  final FlutterSecureStorage storage;

  HttpClient(this.storage, [http.Client? client])
    : _client = client ?? http.Client();

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    if (await storage.containsKey(key: StorageKeys.AUTH_TOKEN_KEY) &&
        request.headers[HttpHeaders.authorizationHeader] == null) {
      request.headers[HttpHeaders.authorizationHeader] =
          (await storage.read(key: StorageKeys.AUTH_TOKEN_KEY)) ?? '';
    }

    return _client.send(request);
  }
}
