class ServerException implements Exception {
  final String message;
  final String? code;
  final int? statusCode;

  ServerException({
    required this.message,
    this.code,
    this.statusCode,
  });

  @override
  String toString() => 'ServerException: $message (code: $code, status: $statusCode)';
}

class NetworkException implements Exception {
  final String message;

  NetworkException({this.message = 'Erreur de connexion'});

  @override
  String toString() => 'NetworkException: $message';
}

class CacheException implements Exception {
  final String message;

  CacheException({this.message = 'Erreur de cache'});

  @override
  String toString() => 'CacheException: $message';
}

class AuthException implements Exception {
  final String message;
  final String? code;

  AuthException({required this.message, this.code});

  @override
  String toString() => 'AuthException: $message (code: $code)';
}

class ValidationException implements Exception {
  final String message;
  final Map<String, String>? errors;

  ValidationException({required this.message, this.errors});

  @override
  String toString() => 'ValidationException: $message';
}

class PaymentException implements Exception {
  final String message;
  final String? code;

  PaymentException({required this.message, this.code});

  @override
  String toString() => 'PaymentException: $message (code: $code)';
}

class LocationException implements Exception {
  final String message;

  LocationException({this.message = 'Erreur de géolocalisation'});

  @override
  String toString() => 'LocationException: $message';
}

class PermissionException implements Exception {
  final String message;
  final String? permission;

  PermissionException({required this.message, this.permission});

  @override
  String toString() => 'PermissionException: $message (permission: $permission)';
}