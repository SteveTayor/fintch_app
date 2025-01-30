// ignore_for_file: avoid_dynamic_calls

import "dart:convert";

class GetBanksResponse {
  final String message;
  final bool error;
  final List<Banks>? banks;

  GetBanksResponse({
    required this.message,
    required this.error,
    required this.banks,
  });

  factory GetBanksResponse.fromRawJson(String str) =>
      GetBanksResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory GetBanksResponse.fromJson(Map<String, dynamic> json) =>
      GetBanksResponse(
        message: json["message"],
        error: json["error"],
        banks: json["data"] == null
            ? []
            : List<Banks>.from(json["data"].map((x) => Banks.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "error": error,
        "data": banks == null
            ? []
            : List<dynamic>.from(banks!.map((x) => x.toJson())),
      };
}

class Banks {
  final int id;
  final String code;
  final String name;
  final String logo;
  final DateTime created;

  Banks({
    required this.id,
    required this.code,
    required this.name,
    required this.logo,
    required this.created,
  });

  factory Banks.fromRawJson(String str) => Banks.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Banks.fromJson(Map<String, dynamic> json) => Banks(
        id: json["id"],
        code: json["code"],
        name: json["name"],
        logo: json["logo"],
        created: DateTime.parse(json["created"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "code": code,
        "name": name,
        "logo": logo,
        "created": created.toIso8601String(),
      };
}
