/// Low-level infrastructure exceptions — converted to Failures at the
/// repository boundary.
class DatabaseException implements Exception {
  const DatabaseException(this.message, [this.cause]);
  final String message;
  final Object? cause;

  @override
  String toString() => 'DatabaseException: $message';
}

class AuthException implements Exception {
  const AuthException(this.message);
  final String message;
}

class OtpException implements Exception {
  const OtpException(this.message);
  final String message;
}

class NotFoundException implements Exception {
  const NotFoundException(this.message);
  final String message;
}

class UnauthorizedException implements Exception {
  const UnauthorizedException(this.message);
  final String message;
}
