import 'package:equatable/equatable.dart';

/// Base class for all domain-level failures.
abstract class Failure extends Equatable {
  const Failure({required this.message, this.stackTrace});

  final String message;
  final StackTrace? stackTrace;

  @override
  List<Object?> get props => [message];
}

class DatabaseFailure extends Failure {
  const DatabaseFailure({required super.message, super.stackTrace});
}

class AuthFailure extends Failure {
  const AuthFailure({required super.message});
}

class OtpFailure extends Failure {
  const OtpFailure({required super.message});
}

class OtpExpiredFailure extends OtpFailure {
  const OtpExpiredFailure() : super(message: 'OTP has expired.');
}

class OtpLockedFailure extends OtpFailure {
  const OtpLockedFailure({required super.message});
}

class NotFoundFailure extends Failure {
  const NotFoundFailure({required super.message});
}

class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure({required super.message});
}

class ValidationFailure extends Failure {
  const ValidationFailure({required super.message});
}

class ConflictFailure extends Failure {
  const ConflictFailure({required super.message});
}

class NetworkFailure extends Failure {
  const NetworkFailure({required super.message});
}
