import "dart:convert";

class BvnRequest {
  final String bvn;

  BvnRequest({
    required this.bvn,
  });

  factory BvnRequest.fromRawJson(String str) =>
      BvnRequest.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory BvnRequest.fromJson(Map<String, dynamic> json) => BvnRequest(
        bvn: json["bvn"],
      );

  Map<String, dynamic> toJson() => {
        "bvn": bvn,
      };
}
