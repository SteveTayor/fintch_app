// To parse this JSON data, do
//
//     final ChangePinRequest = ChangePinRequestFromJson(jsonString);

import "dart:convert";

ChangePinRequest ChangePinRequestFromJson(String str) =>
    ChangePinRequest.fromJson(json.decode(str));

String ChangePinRequestToJson(ChangePinRequest data) =>
    json.encode(data.toJson());

class ChangePinRequest {
  final String? oldPin;
  final String? newPin;
  final String? confirmPin;

  ChangePinRequest({
    this.oldPin,
    this.newPin,
    this.confirmPin,
  });

  factory ChangePinRequest.fromJson(Map<String, dynamic> json) =>
      ChangePinRequest(
        oldPin: json["oldPin"],
        newPin: json["newPin"],
        confirmPin: json["confirmPin"],
      );

  Map<String, dynamic> toJson() => {
        "oldPin": oldPin,
        "newPin": newPin,
        "confirmPin": confirmPin,
      };
}
