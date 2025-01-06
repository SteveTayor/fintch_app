import "dart:convert";

class UpdateFirebasePhoneRespnse {
  final bool error;
  final String status;
  final String message;

  UpdateFirebasePhoneRespnse({
    required this.error,
    required this.status,
    required this.message,
  });

  factory UpdateFirebasePhoneRespnse.fromRawJson(String str) =>
      UpdateFirebasePhoneRespnse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory UpdateFirebasePhoneRespnse.fromJson(Map<String, dynamic> json) =>
      UpdateFirebasePhoneRespnse(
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
