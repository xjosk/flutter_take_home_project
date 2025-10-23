abstract class Failure {
  const Failure({this.message = "Error desconocido"});

  final String message;
}

class UnauthorizedFailure extends Failure {
  UnauthorizedFailure({super.message});
}

class UnknownFailure extends Failure {
  UnknownFailure({super.message});
}

class InternetConnectionFailure extends Failure {
  InternetConnectionFailure({super.message});
}

class ServerFailure extends Failure {
  final int statusCode;

  ServerFailure({String? message, required this.statusCode})
    : super(message: message ?? 'Ocurrió un error en el servidor');
}

class DeserializationFailure extends Failure {
  DeserializationFailure({super.message = "Error al convertir información"});
}
