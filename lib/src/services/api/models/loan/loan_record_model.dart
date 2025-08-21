import "arm_user_bank_details.dart";
import "bank_details.dart";
import "loan_document_details.dart";
import "next_of_kin_details.dart";
import "organization_details.dart";

class LoanRecordModel {
  // Required fields
  final String sId; // corresponds to _id
  final String reason;
  final String loanType;
  final num amount;
  final String loanTenor;
  final num interest;
  final String status;
  final String approvalStatus;
  final String note;
  final DateTime createdAt;
  final DateTime updatedAt;
  final LoanDetails loanDetails;
  final String id;
  final String userId;
  final String customId;
  final String firstName;
  final String lastName;
  final String email;
  final List<dynamic> paymentStatus;
  final List<dynamic> paymentAmount;
  final List<dynamic> paymentDate;
  final List<dynamic> paymentId;
  final List<dynamic> paymentMade;

  // Optional fields
  final DateTime? dateOfApproval;
  final DateTime? paybackDate;
  final String? underwriterNote;
  final String? underwriterReason;
  final DateTime? acceptLoanOfferDate;
  final bool? acknowledgement;

  LoanRecordModel({
    required this.sId,
    required this.reason,
    required this.loanType,
    required this.amount,
    required this.loanTenor,
    required this.interest,
    required this.status,
    required this.approvalStatus,
    required this.note,
    required this.createdAt,
    required this.updatedAt,
    required this.loanDetails,
    required this.id,
    required this.userId,
    required this.customId,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.paymentStatus,
    required this.paymentAmount,
    required this.paymentDate,
    required this.paymentId,
    required this.paymentMade,
    this.dateOfApproval,
    this.paybackDate,
    this.underwriterNote,
    this.underwriterReason,
    this.acceptLoanOfferDate,
    this.acknowledgement,
  });

  factory LoanRecordModel.fromJson(Map<String, dynamic> json) {
    return LoanRecordModel(
      sId: json["_id"] as String,
      reason: json["reason"] as String,
      loanType: json["loanType"] as String,
      amount: json["amount"] as num,
      loanTenor: json["loanTenor"] as String,
      interest: json["interest"] as num,
      status: json["status"] as String,
      approvalStatus: json["approvalStatus"] as String,
      note: json["note"] as String,
      createdAt: DateTime.parse(json["createdAt"] as String),
      updatedAt: DateTime.parse(json["updatedAt"] as String),
      dateOfApproval: json["dateOfApproval"] != null
          ? DateTime.parse(json["dateOfApproval"] as String)
          : null,
      paybackDate: json["paybackDate"] != null
          ? DateTime.parse(json["paybackDate"] as String)
          : null,
      underwriterNote: json["underwriterNote"] as String?,
      underwriterReason: json["underwriterReason"] as String?,
      acceptLoanOfferDate: json["acceptLoanOfferDate"] != null
          ? DateTime.parse(json["acceptLoanOfferDate"] as String)
          : null,
      acknowledgement: json["acknowledgement"] as bool?,
      loanDetails:
          LoanDetails.fromJson(json["loanDetails"] as Map<String, dynamic>),
      id: json["id"] as String,
      userId: json["userId"] as String,
      customId: json["customId"] as String,
      firstName: json["firstName"] as String,
      lastName: json["lastName"] as String,
      email: json["email"] as String,
      paymentStatus: json["paymentStatus"] as List<dynamic>,
      paymentAmount: json["paymentAmount"] as List<dynamic>,
      paymentDate: json["paymentDate"] as List<dynamic>,
      paymentId: json["paymentId"] as List<dynamic>,
      paymentMade: json["paymentMade"] as List<dynamic>,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "_id": sId,
      "reason": reason,
      "loanType": loanType,
      "amount": amount,
      "loanTenor": loanTenor,
      "interest": interest,
      "status": status,
      "approvalStatus": approvalStatus,
      "note": note,
      "createdAt": createdAt.toIso8601String(),
      "updatedAt": updatedAt.toIso8601String(),
      "dateOfApproval": dateOfApproval?.toIso8601String(),
      "paybackDate": paybackDate?.toIso8601String(),
      "underwriterNote": underwriterNote,
      "underwriterReason": underwriterReason,
      "acceptLoanOfferDate": acceptLoanOfferDate?.toIso8601String(),
      "acknowledgement": acknowledgement,
      "loanDetails": loanDetails.toJson(),
      "id": id,
      "userId": userId,
      "customId": customId,
      "firstName": firstName,
      "lastName": lastName,
      "email": email,
      "paymentStatus": paymentStatus,
      "paymentAmount": paymentAmount,
      "paymentDate": paymentDate,
      "paymentId": paymentId,
      "paymentMade": paymentMade,
    };
  }
}

class LoanDetails {
  final String? sId; // corresponds to _id in loanDetails
  final String? userId;
  final OrganizationDetails? organizationDetails;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? v;
  final NextOfKinDetails? nextOfKinDetails;
  final BankDetails? bankDetails;
  final LoanDocumentDetails? loanDocumentDetails;
  final ArmUserBankDetails? armUserBankDetails;

  LoanDetails({
    required this.sId,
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

  factory LoanDetails.fromJson(Map<String, dynamic> json) {
    return LoanDetails(
      sId: json["_id"] as String,
      userId: json["userId"] as String,
      organizationDetails: json["organizationDetails"] != null
          ? OrganizationDetails.fromJson(json["organizationDetails"])
          : null,
      createdAt: json["createdAt"] != null
          ? DateTime.tryParse(json["createdAt"])
          : null,
      updatedAt: json["updatedAt"] != null
          ? DateTime.tryParse(json["updatedAt"])
          : null,
      // createdAt: DateTime.parse(json["createdAt"] as String),
      // updatedAt: DateTime.parse(json["updatedAt"] as String),
      // v: json["__v"] as int,
      // nextOfKinDetails: NextOfKinDetails.fromJson(
      //   json["nextOfKinDetails"] as Map<String, dynamic>,
      // ),
      // bankDetails:
      //     BankDetails.fromJson(json["bankDetails"] as Map<String, dynamic>),
      // loanDocumentDetails: LoanDocumentDetails.fromJson(
      //   json["loanDocumentDetails"] as Map<String, dynamic>,
      // ),
      // armUserBankDetails: ArmUserBankDetails.fromJson(
      //   json["armUserBankDetails"] as Map<String, dynamic>,
      // ),
      v: json["__v"] as int?,
      nextOfKinDetails: json["nextOfKinDetails"] != null
          ? NextOfKinDetails.fromJson(json["nextOfKinDetails"])
          : null,
      bankDetails: json["bankDetails"] != null
          ? BankDetails.fromJson(json["bankDetails"])
          : null,
      loanDocumentDetails: json["loanDocumentDetails"] != null
          ? LoanDocumentDetails.fromJson(json["loanDocumentDetails"])
          : null,
      armUserBankDetails: json["armUserBankDetails"] != null
          ? ArmUserBankDetails.fromJson(json["armUserBankDetails"])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "_id": sId,
      "userId": userId,
      "organizationDetails": organizationDetails?.toJson(),
      "createdAt": createdAt?.toIso8601String(),
      "updatedAt": updatedAt?.toIso8601String(),
      "__v": v,
      "nextOfKinDetails": nextOfKinDetails?.toJson(),
      "bankDetails": bankDetails?.toJson(),
      "loanDocumentDetails": loanDocumentDetails?.toJson(),
      "armUserBankDetails": armUserBankDetails?.toJson(),
    };
  }
}
