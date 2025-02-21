// ignore_for_file: avoid_dynamic_calls

import "dart:convert";

class GetBanksResponse {
  final String message;
  final bool error;
  final List<Bank>? banks;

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
            : List<Bank>.from(json["data"].map((x) => Bank.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "error": error,
        "data": banks == null
            ? []
            : List<dynamic>.from(banks!.map((x) => x.toJson())),
      };
}

class Bank {
  final int id;
  final String code;
  final String name;
  final String logo;
  final DateTime created;

  Bank({
    required this.id,
    required this.code,
    required this.name,
    required this.logo,
    required this.created,
  });

  factory Bank.fromRawJson(String str) => Bank.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Bank.fromJson(Map<String, dynamic> json) => Bank(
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
