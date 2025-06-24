// ignore_for_file: library_private_types_in_public_api

import "dart:convert";

class UploadSingleDocResponse {
  final bool error;
  final int statusCode;
  final String message;
  final _Data? data;

  UploadSingleDocResponse({
    required this.error,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory UploadSingleDocResponse.fromRawJson(String str) =>
      UploadSingleDocResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory UploadSingleDocResponse.fromJson(Map<String, dynamic> json) =>
      UploadSingleDocResponse(
        error: json["error"],
        statusCode: json["statusCode"],
        message: json["message"],
        data: json["data"] == null ? null : _Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "error": error,
        "statusCode": statusCode,
        "message": message,
        "data": data?.toJson(),
      };
}

class _Data {
  final String url;

  _Data({
    required this.url,
  });

  factory _Data.fromJson(Map<String, dynamic> json) => _Data(
        url: json["url"],
      );

  Map<String, dynamic> toJson() => {
        "url": url,
      };
}
