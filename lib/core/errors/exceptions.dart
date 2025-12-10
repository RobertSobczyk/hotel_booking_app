/// Custom exceptions for the app
class ServerException implements Exception {
  final String message;
  final int? statusCode;
  
  const ServerException({required this.message, this.statusCode});

  @override
  String toString() => 'ServerException: $message${statusCode != null ? ' (Status: $statusCode)' : ''}';
}

class NetworkException implements Exception {
  final String message;
  
  const NetworkException({required this.message});

  @override
  String toString() => 'NetworkException: $message';
}

class CacheException implements Exception {
  final String message;
  
  const CacheException({required this.message});

  @override
  String toString() => 'CacheException: $message';
}

class ParsingException implements Exception {
  final String message;
  
  const ParsingException({required this.message});

  @override
  String toString() => 'ParsingException: $message';
}
