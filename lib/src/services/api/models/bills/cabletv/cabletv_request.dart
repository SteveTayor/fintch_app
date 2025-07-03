// To parse this JSON data, do
//
//     final cableTvProviderRequest = cableTvProviderRequestFromJson(jsonString);

import 'dart:convert';

CableTvProviderRequest cableTvProviderRequestFromJson(String str) =>
    CableTvProviderRequest.fromJson(json.decode(str));

String cableTvProviderRequestToJson(CableTvProviderRequest data) =>
    json.encode(data.toJson());

class CableTvProviderRequest {
  final String? command;
  final String? country;
  final String? version;
  final String? productCategory;

  CableTvProviderRequest({
    this.command,
    this.country,
    this.version,
    this.productCategory,
  });

  factory CableTvProviderRequest.fromJson(Map<String, dynamic> json) =>
      CableTvProviderRequest(
        command: json["command"],
        country: json["country"],
        version: json["version"],
        productCategory: json["productCategory"],
      );

  Map<String, dynamic> toJson() => {
        "command": command,
        "country": country,
        "version": version,
        "productCategory": productCategory,
      };
}
