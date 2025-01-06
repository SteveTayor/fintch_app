import "dart:convert";

class VerifyOtpResponse {
  final bool error;
  final String status;
  final String message;

  VerifyOtpResponse({
    required this.error,
    required this.status,
    required this.message,
  });

  factory VerifyOtpResponse.fromRawJson(String str) =>
      VerifyOtpResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory VerifyOtpResponse.fromJson(Map<String, dynamic> json) =>
      VerifyOtpResponse(
        error: json["error"],
        status: json["status"],
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "error": error,
        "status": status,
        "message": message,
      };
}
