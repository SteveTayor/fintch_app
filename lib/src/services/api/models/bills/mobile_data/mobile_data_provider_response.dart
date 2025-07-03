// To parse this JSON data, do
//
//     final mobileDataProviderResponse = mobileDataProviderResponseFromJson(jsonString);

import 'dart:convert';

MobileDataProviderResponse mobileDataProviderResponseFromJson(String str) =>
    MobileDataProviderResponse.fromJson(json.decode(str));

String mobileDataProviderResponseToJson(MobileDataProviderResponse data) =>
    json.encode(data.toJson());

class MobileDataProviderResponse {
  final bool? error;
  final String? message;
  final Data? data;

  MobileDataProviderResponse({
    this.error,
    this.message,
    this.data,
  });

  factory MobileDataProviderResponse.fromJson(Map<String, dynamic> json) =>
      MobileDataProviderResponse(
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
  final Status? status;
  final String? command;
  final int? timestamp;
  final int? reference;
  final Map<String, Result>? result;

  Data({
    this.status,
    this.command,
    this.timestamp,
    this.reference,
    this.result,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        status: json["status"] == null ? null : Status.fromJson(json["status"]),
        command: json["command"],
        timestamp: json["timestamp"],
        reference: json["reference"],
        result: Map.from(json["result"]!)
            .map((k, v) => MapEntry<String, Result>(k, Result.fromJson(v))),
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

class Result {
  final String? id;
  final String? name;
  final String? brandId;
  final ProductType? productType;
  final List<String>? productTypes;
  final List<String>? productCategories;
  final String? currency;
  final List<String>? locations;
  final List<String>? prefixes;
  final Country? country;

  Result({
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

  factory Result.fromJson(Map<String, dynamic> json) => Result(
        id: json["id"],
        name: json["name"],
        brandId: json["brandId"],
        productType: json["productType"] == null
            ? null
            : ProductType.fromJson(json["productType"]),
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

class ProductType {
  final String? id;
  final String? name;

  ProductType({
    this.id,
    this.name,
  });

  factory ProductType.fromJson(Map<String, dynamic> json) => ProductType(
        id: json["id"],
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
      };
}

class Status {
  final int? id;
  final String? name;
  final int? type;
  final String? typeName;

  Status({
    this.id,
    this.name,
    this.type,
    this.typeName,
  });

  factory Status.fromJson(Map<String, dynamic> json) => Status(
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
