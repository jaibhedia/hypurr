import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';

typedef FutureResult<T> = Future<Either<Failure, T>>;
typedef StreamResult<T> = Either<Failure, Stream<T>>;

abstract interface class StreamUseCase<T, Params> {
  StreamResult<T> call(Params params);
}

abstract interface class UseCase<T, Params> {
  FutureResult<T> call(Params params);
}

abstract class Failure {
  final String message;
  Failure(this.message);
}

class ServerFailure extends Failure {
  ServerFailure(super.message);
}

class NetworkFailure extends Failure {
  NetworkFailure(super.message);
}

class AuthFailure extends Failure {
  AuthFailure(super.message);
}

class NoParams {
  const NoParams();
}

Failure mapDioError(DioException e) {
  if (e.type == DioExceptionType.connectionTimeout ||
      e.type == DioExceptionType.receiveTimeout) {
    return NetworkFailure("Connection timeout");
  }

  if (e.type == DioExceptionType.badResponse) {
    return ServerFailure("Server error: ${e.response?.statusCode}");
  }

  return NetworkFailure("Unexpected error");
}
