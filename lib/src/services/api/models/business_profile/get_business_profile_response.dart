import "dart:convert";

import "organization_details.dart";

class GetBusinessProfileResponse {
  final String? id;
  final String? userId;
  final OrganizationDetails? organizationDetails;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? v;

  GetBusinessProfileResponse({
    required this.id,
    required this.userId,
    required this.organizationDetails,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  factory GetBusinessProfileResponse.fromRawJson(String str) =>
      GetBusinessProfileResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory GetBusinessProfileResponse.fromJson(Map<String, dynamic> json) =>
      GetBusinessProfileResponse(
        id: json["_id"],
        userId: json["userId"],
        organizationDetails: json["organizationDetails"] == null
            ? null
            : OrganizationDetails.fromJson(json["organizationDetails"]),
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "userId": userId,
        "organizationDetails": organizationDetails?.toJson(),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}
