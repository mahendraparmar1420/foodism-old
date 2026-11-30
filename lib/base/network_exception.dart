import 'package:dio/dio.dart';
import 'package:foodism/Constraint/string_constraint.dart';



/// Represents exception related to network
class NetworkException implements DioError {
   final String _message;
  final int code;

  NetworkException(
      this._message, {
        this.code = -1,
      });

  String toString() {
    return _message;
  }

  @override
  var error;

  @override
  late RequestOptions request ;

  @override
  Response? response;

  @override
  DioErrorType type = DioErrorType.other;

  @override
  String get message => _message;

  @override
   late RequestOptions requestOptions ;

  @override
  StackTrace? stackTrace;
}

/// Represents there's no internet connection
class NoInternetException extends NetworkException {
  NoInternetException([String? message])
      : super(message ?? 'No internet connection found!');
}

/// Represents error in communicating with server
class ServerConnectionException extends NetworkException {
  ServerConnectionException([String? message])
      : super(
      message ?? StringConstraint.serverError);
}


class FetchDataException extends NetworkException {
  FetchDataException([String? message])
      : super("${StringConstraint.communicationError}: $message");
}

class BadRequestException extends NetworkException {
  BadRequestException([message]) : super("${StringConstraint.invalidRequestText}: $message");
}

class UnauthorisedException extends NetworkException {
  UnauthorisedException([message]) : super("${StringConstraint.unAuthorisedText}: $message");
}

class InvalidInputException extends NetworkException {
  InvalidInputException([String? message]) : super("${StringConstraint.invalidInput}: $message");
}
