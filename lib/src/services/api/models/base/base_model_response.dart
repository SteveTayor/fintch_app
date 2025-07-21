class ApiResponse<T> {
  final bool success;
  final String? message;
  final T? data;
  final String? error;

  ApiResponse({
    required this.success,
    this.message,
    this.data,
    this.error,
  });

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json)? fromJsonT,
  ) {
    return ApiResponse<T>(
      success: json['success'] ?? false,
      message: json['message']?.toString(),
      data: fromJsonT != null ? fromJsonT(json['data']) : json['data'],
      error: json['error']?.toString(),
    );
  }

  Map<String, dynamic> toJson(Object Function(T value)? toJsonT) => {
        'success': success,
        'message': message,
        'data': toJsonT != null && data != null ? toJsonT(data as T) : data,
        'error': error,
      };
}
