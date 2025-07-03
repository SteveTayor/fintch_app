// To parse this JSON data, do
//
//     final airtimeProviderResponse = airtimeProviderResponseFromJson(jsonString);

import 'dart:convert';

AirtimeProviderResponse airtimeProviderResponseFromJson(String str) =>
    AirtimeProviderResponse.fromJson(json.decode(str));

String airtimeProviderResponseToJson(AirtimeProviderResponse data) =>
    json.encode(data.toJson());

class AirtimeProviderResponse {
  final bool? error;
  final String? message;
  final AirtimeProviderData? data;

  AirtimeProviderResponse({
    this.error,
    this.message,
    this.data,
  });

  factory AirtimeProviderResponse.fromJson(Map<String, dynamic> json) =>
      AirtimeProviderResponse(
        error: json["error"],
        message: json["message"],
        data: json["data"] == null
            ? null
            : AirtimeProviderData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "error": error,
        "message": message,
        "data": data?.toJson(),
      };
}

class AirtimeProviderData {
  final AirtimeProviderStatus? status;
  final String? command;
  final int? timestamp;
  final int? reference;
  final Map<String, AirtimeProviderResult>? result;

  AirtimeProviderData({
    this.status,
    this.command,
    this.timestamp,
    this.reference,
    this.result,
  });

  factory AirtimeProviderData.fromJson(Map<String, dynamic> json) =>
      AirtimeProviderData(
        status: json["status"] == null
            ? null
            : AirtimeProviderStatus.fromJson(json["status"]),
        command: json["command"],
        timestamp: json["timestamp"],
        reference: json["reference"],
        result: Map.from(json["result"]!).map((k, v) =>
            MapEntry<String, AirtimeProviderResult>(
                k, AirtimeProviderResult.fromJson(v))),
      );

  Map<String, dynamic> toJson() => {
        "status": status?.toJson(),
        "command": command,
        "timestamp": timestamp,
        "reference": reference,
        "result": Map.from(result!)
            .map((k, v) => MapEntry<String, dynamic>(k, v.toJson())),
      };
}

class AirtimeProviderResult {
  final String? id;
  final String? name;
  final String? brandId;
  final AirtimeProviderProductType? productType;
  final List<String>? productTypes;
  final List<String>? productCategories;
  final String? currency;
  final List<String>? locations;
  final List<String>? prefixes;
  final Country? country;

  AirtimeProviderResult({
    this.id,
    this.name,
    this.brandId,
    this.productType,
    this.productTypes,
    this.productCategories,
    this.currency,
    this.locations,
    this.prefixes,
    this.country,
  });

  factory AirtimeProviderResult.fromJson(Map<String, dynamic> json) =>
      AirtimeProviderResult(
        id: json["id"],
        name: json["name"],
        brandId: json["brandId"],
        productType: json["productType"] == null
            ? null
            : AirtimeProviderProductType.fromJson(json["productType"]),
        productTypes: json["productTypes"] == null
            ? []
            : List<String>.from(json["productTypes"]!.map((x) => x)),
        productCategories: json["productCategories"] == null
            ? []
            : List<String>.from(json["productCategories"]!.map((x) => x)),
        currency: json["currency"],
        locations: json["locations"] == null
            ? []
            : List<String>.from(json["locations"]!.map((x) => x)),
        prefixes: json["prefixes"] == null
            ? []
            : List<String>.from(json["prefixes"]!.map((x) => x)),
        country:
            json["country"] == null ? null : Country.fromJson(json["country"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "brandId": brandId,
        "productType": productType?.toJson(),
        "productTypes": productTypes == null
            ? []
            : List<dynamic>.from(productTypes!.map((x) => x)),
        "productCategories": productCategories == null
            ? []
            : List<dynamic>.from(productCategories!.map((x) => x)),
        "currency": currency,
        "locations": locations == null
            ? []
            : List<dynamic>.from(locations!.map((x) => x)),
        "prefixes":
            prefixes == null ? [] : List<dynamic>.from(prefixes!.map((x) => x)),
        "country": country?.toJson(),
      };
}

class Country {
  final String? id;
  final String? name;
  final List<String>? prefixes;
  final List<String>? operatorPrefixes;
  final MsisdnLength? msisdnLength;

  Country({
    this.id,
    this.name,
    this.prefixes,
    this.operatorPrefixes,
    this.msisdnLength,
  });

  factory Country.fromJson(Map<String, dynamic> json) => Country(
        id: json["id"],
        name: json["name"],
        prefixes: json["prefixes"] == null
            ? []
            : List<String>.from(json["prefixes"]!.map((x) => x)),
        operatorPrefixes: json["operatorPrefixes"] == null
            ? []
            : List<String>.from(json["operatorPrefixes"]!.map((x) => x)),
        msisdnLength: json["msisdnLength"] == null
            ? null
            : MsisdnLength.fromJson(json["msisdnLength"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "prefixes":
            prefixes == null ? [] : List<dynamic>.from(prefixes!.map((x) => x)),
        "operatorPrefixes": operatorPrefixes == null
            ? []
            : List<dynamic>.from(operatorPrefixes!.map((x) => x)),
        "msisdnLength": msisdnLength?.toJson(),
      };
}

class MsisdnLength {
  final String? min;
  final String? max;

  MsisdnLength({
    this.min,
    this.max,
  });

  factory MsisdnLength.fromJson(Map<String, dynamic> json) => MsisdnLength(
        min: json["min"],
        max: json["max"],
      );

  Map<String, dynamic> toJson() => {
        "min": min,
        "max": max,
      };
}

class AirtimeProviderProductType {
  final String? id;
  final String? name;

  AirtimeProviderProductType({
    this.id,
    this.name,
  });

  factory AirtimeProviderProductType.fromJson(Map<String, dynamic> json) =>
      AirtimeProviderProductType(
        id: json["id"],
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
      };
}

class AirtimeProviderStatus {
  final int? id;
  final String? name;
  final int? type;
  final String? typeName;

  AirtimeProviderStatus({
    this.id,
    this.name,
    this.type,
    this.typeName,
  });

  factory AirtimeProviderStatus.fromJson(Map<String, dynamic> json) =>
      AirtimeProviderStatus(
        id: json["id"],
        name: json["name"],
        type: json["type"],
        typeName: json["typeName"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "type": type,
        "typeName": typeName,
      };
}
