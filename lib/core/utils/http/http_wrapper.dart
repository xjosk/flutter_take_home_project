import 'dart:io';
import 'package:logger/logger.dart';
import 'package:flutter_take_home_project/flutter_take_home_project.dart';
import 'package:dartz/dartz.dart';
import 'package:http/http.dart';

typedef FailureResponse<T> =
    Future<Either<Failure, T>> Function(Failure failure, Response? response)?;

class HttpWrapper {
  final HttpClient _httpClient;
  final Logger _logger;

  const HttpWrapper({required HttpClient httpClient, required Logger logger})
    : _httpClient = httpClient,
      _logger = logger;

  Future<Either<Failure, T>> _handleFailure<T>({
    required Failure failure,
    Response? response,
    FailureResponse<T>? failureResponse,
  }) async {
    return await failureResponse?.call(failure, response) ?? left(failure);
  }

  Future<Either<Failure, T>> simpleHttpWrapper<T>({
    String method = "GET",
    required Uri url,
    Future<Request> Function(Request request)? onRequest,
    required Future<Either<Failure, T>> Function(Response response)
    onSuccessResponse,
    FailureResponse<T>? onFailureResponse,
  }) async {
    try {
      final baseRequest = Request(method, url);
      final request = await onRequest?.call(baseRequest) ?? baseRequest;
      final streamed = await _httpClient.send(request);
      final bodyBytes = await ByteStream(streamed.stream).toBytes();
      final response = Response.bytes(
        bodyBytes,
        streamed.statusCode,
        request: streamed.request,
        headers: streamed.headers,
        isRedirect: streamed.isRedirect,
        persistentConnection: streamed.persistentConnection,
        reasonPhrase: streamed.reasonPhrase,
      );

      _logger.d("Request to ${response.request?.url} performed");

      if (response.statusCode >= 200 && response.statusCode <= 299) {
        try {
          final rightResponse = await onSuccessResponse(response);

          _logger.d(response.body);

          return rightResponse;
        } catch (e, stackTrace) {
          _logger.e(
            "Deserialization Failure",
            error: e,
            stackTrace: stackTrace,
          );

          return await _handleFailure(
            failure: DeserializationFailure(message: e.toString()),
            response: response,
            failureResponse: onFailureResponse,
          );
        }
      }

      _logger.e("Server Failure", error: response.reasonPhrase);

      return await _handleFailure(
        failure: ServerFailure(
          statusCode: response.statusCode,
          message: response.reasonPhrase,
        ),
        response: response,
        failureResponse: onFailureResponse,
      );
    } on SocketException catch (error, stackTrace) {
      _logger.e(
        "Internet Connection Failure",
        error: error,
        stackTrace: stackTrace,
      );
      return await _handleFailure(
        failure: InternetConnectionFailure(message: error.message),
        response: null,
        failureResponse: onFailureResponse,
      );
    } catch (error, stackTrace) {
      _logger.e("Unknown Failure", error: error, stackTrace: stackTrace);
      return await _handleFailure(
        failure: UnknownFailure(message: error.toString()),
        response: null,
        failureResponse: onFailureResponse,
      );
    }
  }
}
