import "dart:convert";

class CheckPinResponse {
  final bool error;
  final Data data;
  final String message;

  CheckPinResponse({
    required this.error,
    required this.data,
    required this.message,
  });

  factory CheckPinResponse.fromRawJson(String str) =>
      CheckPinResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CheckPinResponse.fromJson(Map<String, dynamic> json) =>
      CheckPinResponse(
        error: json["error"],
        data: Data.fromJson(json["data"]),
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "error": error,
        "data": data.toJson(),
        "message": message,
      };
}

class Data {
  final bool hasPin;

  Data({
    required this.hasPin,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        hasPin: json["hasPin"],
      );

  Map<String, dynamic> toJson() => {
        "hasPin": hasPin,
      };
}
