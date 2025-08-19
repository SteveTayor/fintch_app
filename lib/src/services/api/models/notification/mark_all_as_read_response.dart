// To parse this JSON data, do
//
//     final markAllAsReadResponse = markAllAsReadResponseFromJson(jsonString);

import 'dart:convert';

MarkAllAsReadResponse markAllAsReadResponseFromJson(String str) =>
    MarkAllAsReadResponse.fromJson(json.decode(str));

String markAllAsReadResponseToJson(MarkAllAsReadResponse data) =>
    json.encode(data.toJson());

class MarkAllAsReadResponse {
  bool? error;
  String? message;
  Data? data;

  MarkAllAsReadResponse({
    this.error,
    this.message,
    this.data,
  });

  factory MarkAllAsReadResponse.fromJson(Map<String, dynamic> json) =>
      MarkAllAsReadResponse(
        error: json["error"],
        message: json["message"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "error": error,
        "message": message,
        "data": data?.toJson(),
      };
}

class Data {
  int? modifiedCount;

  Data({
    this.modifiedCount,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        modifiedCount: json["modifiedCount"],
      );

  Map<String, dynamic> toJson() => {
        "modifiedCount": modifiedCount,
      };
}
