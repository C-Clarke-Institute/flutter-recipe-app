
enum ApiErrorType {
  network,
  timeout,
  http,
  invalidResponse
}


class ApiException implements Exception {

  final String message;
  final ApiErrorType type;
  final int? statusCode;

  const ApiException({
    required this.message,
    required this.type,
    this.statusCode
  });

  @override
  String toString() => message;
}