import "dart:convert";

class SendOtpResponse {
  final bool error;
  final String status;
  final String message;

  SendOtpResponse({
    required this.error,
    required this.status,
    required this.message,
  });

  factory SendOtpResponse.fromRawJson(String str) =>
      SendOtpResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SendOtpResponse.fromJson(Map<String, dynamic> json) =>
      SendOtpResponse(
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
