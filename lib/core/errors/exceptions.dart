class AuthException implements Exception {
  const AuthException({required this.message, this.code = 'auth-error'});

  final String message;
  final String code;

  @override
  String toString() => 'AuthException(code: $code, message: $message)';
}

class NetworkException implements Exception {
  const NetworkException({
    this.message =
        'No internet connection. Please check your network and try again.',
  });

  final String message;

  @override
  String toString() => 'NetworkException(message: $message)';
}
