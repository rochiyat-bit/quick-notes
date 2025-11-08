import 'package:equatable/equatable.dart';

/// Base failure class for domain layer
abstract class Failure extends Equatable {
  final String message;
  final String? code;

  const Failure(this.message, [this.code]);

  @override
  List<Object?> get props => [message, code];
}

/// Server-related failures
class ServerFailure extends Failure {
  const ServerFailure(String message, [String? code]) : super(message, code);
}

/// Cache-related failures
class CacheFailure extends Failure {
  const CacheFailure(String message, [String? code]) : super(message, code);
}

/// Network-related failures
class NetworkFailure extends Failure {
  const NetworkFailure(String message, [String? code]) : super(message, code);
}

/// Authentication-related failures
class AuthFailure extends Failure {
  const AuthFailure(String message, [String? code]) : super(message, code);
}

/// Sync-related failures
class SyncFailure extends Failure {
  const SyncFailure(String message, [String? code]) : super(message, code);
}

/// Permission-related failures
class PermissionFailure extends Failure {
  const PermissionFailure(String message, [String? code]) : super(message, code);
}

/// Validation-related failures
class ValidationFailure extends Failure {
  const ValidationFailure(String message, [String? code]) : super(message, code);
}

/// Not found failures
class NotFoundFailure extends Failure {
  const NotFoundFailure(String message, [String? code]) : super(message, code);
}

/// Conflict failures (for sync conflicts)
class ConflictFailure extends Failure {
  const ConflictFailure(String message, [String? code]) : super(message, code);
}

/// Unexpected failures
class UnexpectedFailure extends Failure {
  const UnexpectedFailure(String message, [String? code]) : super(message, code);
}
