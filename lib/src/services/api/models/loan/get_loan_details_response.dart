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

  factory GetLoanDetailsResponse.fromRawJson(String str) {
    try {
      final decoded = json.decode(str);
      if (decoded is Map<String, dynamic>) {
        return GetLoanDetailsResponse.fromJson(decoded);
      } else if (decoded is Map) {
        // defensive conversion
        return GetLoanDetailsResponse.fromJson(
            Map<String, dynamic>.from(decoded));
      } else {
        throw FormatException(
            'Expected JSON object but got ${decoded.runtimeType}');
      }
    } catch (e, st) {
      print('❌ Error in GetLoanDetailsResponse.fromRawJson: $e');
      print('❌ Raw JSON: $str');
      print('❌ Stack: $st');
      rethrow;
    }
  }

  String toRawJson() => json.encode(toJson());

  factory GetLoanDetailsResponse.fromJson(Map<String, dynamic> json) {
    // helper parsers
    String parseString(dynamic x) => x == null ? '' : x.toString();
    DateTime? parseDate(dynamic x) {
      if (x == null) return null;
      final s = x.toString();
      return DateTime.tryParse(s);
    }

    int parseInt(dynamic x) {
      if (x == null) return 0;
      if (x is int) return x;
      if (x is double) return x.toInt();
      final s = x.toString();
      return int.tryParse(s) ?? (double.tryParse(s)?.toInt() ?? 0);
    }

    T? parseNested<T>(
      dynamic nested,
      T Function(Map<String, dynamic>) constructor,
    ) {
      if (nested == null) return null;
      try {
        if (nested is Map<String, dynamic>) {
          return constructor(nested);
        } else if (nested is Map) {
          return constructor(Map<String, dynamic>.from(nested));
        } else {
          return null;
        }
      } catch (e) {
        // Swallow here and return null so one bad nested model doesn't break whole parsing.
        print('⚠️ Failed parsing nested object: $e');
        return null;
      }
    }

    try {
      final created = parseDate(json["createdAt"]) ?? DateTime.now();
      return GetLoanDetailsResponse(
        id: parseString(json["_id"]),
        userId: parseString(json["userId"]),
        organizationDetails: parseNested<OrganizationDetails>(
          json["organizationDetails"],
          (m) => OrganizationDetails.fromJson(m),
        ),
        createdAt: created,
        updatedAt: parseDate(json["updatedAt"]),
        v: parseInt(json["__v"]),
        nextOfKinDetails: parseNested<NextOfKinDetails>(
          json["nextOfKinDetails"],
          (m) => NextOfKinDetails.fromJson(m),
        ),
        bankDetails: parseNested<BankDetails>(
          json["bankDetails"],
          (m) => BankDetails.fromJson(m),
        ),
        loanDocumentDetails: parseNested<LoanDocumentDetails>(
          json["loanDocumentDetails"],
          (m) => LoanDocumentDetails.fromJson(m),
        ),
        armUserBankDetails: parseNested<ArmUserBankDetails>(
          json["armUserBankDetails"],
          (m) => ArmUserBankDetails.fromJson(m),
        ),
      );
    } catch (e, st) {
      print('❌ Error in GetLoanDetailsResponse.fromJson: $e');
      print('❌ Failed JSON: $json');
      print('❌ Stack: $st');
      rethrow;
    }
  }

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
