/// Base exception class for data layer
class AppException implements Exception {
  final String message;
  final String? code;
  final dynamic originalError;

  AppException(this.message, [this.code, this.originalError]);

  @override
  String toString() => 'AppException: $message${code != null ? ' ($code)' : ''}';
}

/// Server exceptions
class ServerException extends AppException {
  ServerException(String message, [String? code, dynamic originalError])
      : super(message, code, originalError);

  @override
  String toString() => 'ServerException: $message${code != null ? ' ($code)' : ''}';
}

/// Cache exceptions
class CacheException extends AppException {
  CacheException(String message, [String? code, dynamic originalError])
      : super(message, code, originalError);

  @override
  String toString() => 'CacheException: $message${code != null ? ' ($code)' : ''}';
}

/// Network exceptions
class NetworkException extends AppException {
  NetworkException(String message, [String? code, dynamic originalError])
      : super(message, code, originalError);

  @override
  String toString() => 'NetworkException: $message${code != null ? ' ($code)' : ''}';
}

/// Authentication exceptions
class AuthException extends AppException {
  AuthException(String message, [String? code, dynamic originalError])
      : super(message, code, originalError);

  @override
  String toString() => 'AuthException: $message${code != null ? ' ($code)' : ''}';
}

/// Sync exceptions
class SyncException extends AppException {
  SyncException(String message, [String? code, dynamic originalError])
      : super(message, code, originalError);

  @override
  String toString() => 'SyncException: $message${code != null ? ' ($code)' : ''}';
}

/// Permission exceptions
class PermissionException extends AppException {
  PermissionException(String message, [String? code, dynamic originalError])
      : super(message, code, originalError);

  @override
  String toString() => 'PermissionException: $message${code != null ? ' ($code)' : ''}';
}

/// Validation exceptions
class ValidationException extends AppException {
  ValidationException(String message, [String? code, dynamic originalError])
      : super(message, code, originalError);

  @override
  String toString() => 'ValidationException: $message${code != null ? ' ($code)' : ''}';
}

/// Not found exceptions
class NotFoundException extends AppException {
  NotFoundException(String message, [String? code, dynamic originalError])
      : super(message, code, originalError);

  @override
  String toString() => 'NotFoundException: $message${code != null ? ' ($code)' : ''}';
}

/// Conflict exceptions (for sync conflicts)
class ConflictException extends AppException {
  ConflictException(String message, [String? code, dynamic originalError])
      : super(message, code, originalError);

  @override
  String toString() => 'ConflictException: $message${code != null ? ' ($code)' : ''}';
}
