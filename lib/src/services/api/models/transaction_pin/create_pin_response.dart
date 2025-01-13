import "dart:convert";

class CreatePinResponse {
  final bool error;
  final dynamic data;
  final String message;

  CreatePinResponse({
    required this.error,
    required this.data,
    required this.message,
  });

  factory CreatePinResponse.fromRawJson(String str) =>
      CreatePinResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CreatePinResponse.fromJson(Map<String, dynamic> json) =>
      CreatePinResponse(
        error: json["error"],
        data: json["data"],
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "error": error,
        "data": data,
        "message": message,
      };
}
