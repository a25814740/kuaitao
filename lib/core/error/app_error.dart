enum AppErrorType {
  network,
  timeout,
  unauthorized,
  validation,
  server,
  unknown
}

class AppError implements Exception {

  AppError({
    required this.message,
    required this.type,
    this.originalError,
  });
  final String message;
  final AppErrorType type;
  final dynamic originalError;

  @override
  String toString() => 'AppError: $message ($type)';
}
