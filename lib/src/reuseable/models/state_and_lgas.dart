import "dart:convert";

class NigerianStateAndLgas {
  final String state;
  final String alias;
  final List<String> lgas;

  NigerianStateAndLgas({
    required this.state,
    required this.alias,
    required this.lgas,
  });

  factory NigerianStateAndLgas.fromRawJson(String str) =>
      NigerianStateAndLgas.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory NigerianStateAndLgas.fromJson(Map<String, dynamic> json) =>
      NigerianStateAndLgas(
        state: json["state"],
        alias: json["alias"],
        // ignore: avoid_dynamic_calls
        lgas: List<String>.from(json["lgas"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "state": state,
        "alias": alias,
        "lgas": List<dynamic>.from(lgas.map((x) => x)),
      };
}
