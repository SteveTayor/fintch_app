import "dart:convert";

class CreatePinRequest {
  final String newPin;
  final String confirmPin;

  CreatePinRequest({
    required this.newPin,
    required this.confirmPin,
  });

  factory CreatePinRequest.fromRawJson(String str) =>
      CreatePinRequest.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CreatePinRequest.fromJson(Map<String, dynamic> json) =>
      CreatePinRequest(
        newPin: json["newPin"],
        confirmPin: json["confirmPin"],
      );

  Map<String, dynamic> toJson() => {
        "newPin": newPin,
        "confirmPin": confirmPin,
      };
}
