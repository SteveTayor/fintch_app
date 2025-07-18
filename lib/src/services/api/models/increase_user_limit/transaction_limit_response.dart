class IncreaseUserTransactionLimitResponse {
  final bool error;
  final String message;
  final dynamic data;

  IncreaseUserTransactionLimitResponse({
    required this.error,
    required this.message,
    this.data,
  });

  factory IncreaseUserTransactionLimitResponse.fromJson(
    Map<String, dynamic> json,
  ) {
    return IncreaseUserTransactionLimitResponse(
      error: json["error"] as bool,
      message: json["message"] as String,
      data: json["data"],
    );
  }
}
