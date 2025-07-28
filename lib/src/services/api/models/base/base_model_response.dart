class ApiResponse<T> {
  final String message;
  final T? data;
  final bool error;

  ApiResponse({
    required this.message,
    this.data,
    required this.error,
  });

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json)? fromJsonT,
  ) {
    return ApiResponse<T>(
      message: json['message'],
      data: fromJsonT != null ? fromJsonT(json['data']) : json['data'],
      error: json['error'],
    );
  }

  Map<String, dynamic> toJson(Object Function(T value)? toJsonT) => {
        'message': message,
        'data': toJsonT != null && data != null ? toJsonT(data as T) : data,
        'error': error,
      };
}
