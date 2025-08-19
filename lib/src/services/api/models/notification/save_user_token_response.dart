// To parse this JSON data, do
//
//     final saveUserTokenResponse = saveUserTokenResponseFromJson(jsonString);

import 'dart:convert';

SaveUserTokenResponse saveUserTokenResponseFromJson(String str) =>
    SaveUserTokenResponse.fromJson(json.decode(str));

String saveUserTokenResponseToJson(SaveUserTokenResponse data) =>
    json.encode(data.toJson());

class SaveUserTokenResponse {
  bool? error;
  String? message;

  SaveUserTokenResponse({
    this.error,
    this.message,
  });

  factory SaveUserTokenResponse.fromJson(Map<String, dynamic> json) =>
      SaveUserTokenResponse(
        error: json["error"],
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "error": error,
        "message": message,
      };
}
