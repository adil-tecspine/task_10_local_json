class ApiException implements Exception {
  ApiException({
    required this.message,
    this.statusCode,
    this.responseBody,
    this.cause,
  });

  final String message;
  final int? statusCode;
  final String? responseBody;
  final Object? cause;

  @override
  String toString() {
    final buffer = StringBuffer('ApiException: $message');
    if (statusCode != null) {
      buffer.write(' (statusCode: $statusCode)');
    }
    if (responseBody != null && responseBody!.isNotEmpty) {
      buffer.write(', responseBody: $responseBody');
    }
    if (cause != null) {
      buffer.write(', cause: $cause');
    }
    return buffer.toString();
  }
}
