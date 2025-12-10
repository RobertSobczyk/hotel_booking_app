import 'package:equatable/equatable.dart';

/// Base class for all failures in the app
abstract class Failure extends Equatable {
  final String message;

  const Failure({required this.message});

  @override
  List<Object?> get props => [message];
}

/// Failure for network-related errors
class NetworkFailure extends Failure {
  const NetworkFailure({required String message}) : super(message: message);
}

/// Failure for server-related errors
class ServerFailure extends Failure {
  final int? statusCode;
  
  const ServerFailure({required String message, this.statusCode}) 
      : super(message: message);

  @override
  List<Object?> get props => [message, statusCode];
}

/// Failure for cache-related errors
class CacheFailure extends Failure {
  const CacheFailure({required String message}) : super(message: message);
}

/// Failure for data parsing errors
class ParsingFailure extends Failure {
  const ParsingFailure({required String message}) : super(message: message);
}
