enum AppErrorType {
  network,
  timeout,
  unauthorized,
  validation,
  server,
  unknown
}

class AppError implements Exception {
  final String message;
  final AppErrorType type;
  final dynamic originalError;

  AppError({
    required this.message,
    required this.type,
    this.originalError,
  });

  @override
  String toString() => 'AppError: $message ($type)';
}
