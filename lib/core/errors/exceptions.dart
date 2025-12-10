/// Custom exceptions for the app
class ServerException implements Exception {
  final String message;
  const ServerException([this.message = 'Server exception occurred']);

  @override
  String toString() => 'ServerException: $message';
}

class NetworkException implements Exception {
  final String message;
  const NetworkException([this.message = 'Network exception occurred']);

  @override
  String toString() => 'NetworkException: $message';
}

class CacheException implements Exception {
  final String message;
  const CacheException([this.message = 'Cache exception occurred']);

  @override
  String toString() => 'CacheException: $message';
}

class ParsingException implements Exception {
  final String message;
  const ParsingException([this.message = 'Parsing exception occurred']);

  @override
  String toString() => 'ParsingException: $message';
}
