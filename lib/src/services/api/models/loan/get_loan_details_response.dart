import "dart:convert";

import "arm_user_bank_details.dart";
import "bank_details.dart";
import "loan_document_details.dart";
import "next_of_kin_details.dart";
import "organization_details.dart";

class GetLoanDetailsResponse {
  final String id;
  final String userId;
  final OrganizationDetails? organizationDetails;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final int v;
  final NextOfKinDetails? nextOfKinDetails;
  final BankDetails? bankDetails;
  final LoanDocumentDetails? loanDocumentDetails;
  final ArmUserBankDetails? armUserBankDetails;

  GetLoanDetailsResponse({
    required this.id,
    required this.userId,
    required this.organizationDetails,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
    required this.nextOfKinDetails,
    required this.bankDetails,
    required this.loanDocumentDetails,
    required this.armUserBankDetails,
  });

  factory GetLoanDetailsResponse.fromRawJson(String str) =>
      GetLoanDetailsResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory GetLoanDetailsResponse.fromJson(Map<String, dynamic> json) =>
      GetLoanDetailsResponse(
        id: json["_id"],
        userId: json["userId"],
        organizationDetails: json["organizationDetails"] == null
            ? null
            : OrganizationDetails.fromJson(json["organizationDetails"]),
        createdAt: DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        nextOfKinDetails: json["nextOfKinDetails"] == null
            ? null
            : NextOfKinDetails.fromJson(json["nextOfKinDetails"]),
        bankDetails: json["bankDetails"] == null
            ? null
            : BankDetails.fromJson(json["bankDetails"]),
        loanDocumentDetails: json["loanDocumentDetails"] == null
            ? null
            : LoanDocumentDetails.fromJson(json["loanDocumentDetails"]),
        armUserBankDetails: json["armUserBankDetails"] == null? null :
            ArmUserBankDetails.fromJson(json["armUserBankDetails"]),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "userId": userId,
        "organizationDetails": organizationDetails?.toJson(),
        "createdAt": createdAt.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "nextOfKinDetails": nextOfKinDetails?.toJson(),
        "bankDetails": bankDetails?.toJson(),
        "loanDocumentDetails": loanDocumentDetails?.toJson(),
        "armUserBankDetails": armUserBankDetails?.toJson(),
      };
}
