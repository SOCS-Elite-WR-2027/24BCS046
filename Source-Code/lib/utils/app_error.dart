/// Standardized application error representation.
class AppError implements Exception {
  const AppError({
    required this.message,
    this.code = 'unknown_error',
    this.cause,
  });

  final String message;
  final String code;
  final Object? cause;

  @override
  String toString() => 'AppError($code): $message';
}
