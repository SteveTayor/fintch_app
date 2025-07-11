// ignore_for_file: avoid_dynamic_calls

import "dart:convert";

class GetLoanByIdResponse {
  final String id;
  final String email;
  final String reason;
  final String loanType;
  final num amount;
  final String loanTenor;
  final num interest;
  final String status;
  final String approvalStatus;
  final String note;
  final String userId;
  final dynamic disbursedBy;
  final List<dynamic>? repaymentScheduleDates;
  final bool oldUser;
  final dynamic oldId;
  final String? approvedBy;
  final String? paystackStatus;
  final dynamic transferCode;
  final dynamic referenceCode;
  final dynamic merchantBusinessName;
  final dynamic redirectUrl;
  final dynamic authorizationCode;
  final dynamic reference;
  final dynamic accessCode;
  final dynamic merchantAccountNumber;
  final dynamic merchantEmail;
  final dynamic merchantPhoneNumber;
  final String? customId;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final int v;
  final DateTime? dateOfApproval;
  final num? monthlyRepaymentAmount;
  final num? numberOfRepayments;
  final DateTime? paybackDate;
  final num? totalInterestAmount;
  final num? totalrepaymentAmount;
  final String? underwriterNote;
  final bool? acceptLoanOffer;
  final DateTime? acceptLoanOfferDate;
  final List<dynamic> paymentStatus;
  final List<dynamic> paymentAmount;
  final List<dynamic> paymentDate;
  final List<dynamic> paymentId;
  final List<dynamic> paymentMade;

  GetLoanByIdResponse({
    required this.id,
    required this.email,
    required this.reason,
    required this.loanType,
    required this.amount,
    required this.loanTenor,
    required this.interest,
    required this.status,
    required this.approvalStatus,
    required this.note,
    required this.userId,
    required this.disbursedBy,
    required this.repaymentScheduleDates,
    required this.oldUser,
    required this.oldId,
    required this.approvedBy,
    required this.paystackStatus,
    required this.transferCode,
    required this.referenceCode,
    required this.merchantBusinessName,
    required this.redirectUrl,
    required this.authorizationCode,
    required this.reference,
    required this.accessCode,
    required this.merchantAccountNumber,
    required this.merchantEmail,
    required this.merchantPhoneNumber,
    required this.customId,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
    required this.dateOfApproval,
    required this.monthlyRepaymentAmount,
    required this.numberOfRepayments,
    required this.paybackDate,
    required this.totalInterestAmount,
    required this.totalrepaymentAmount,
    required this.underwriterNote,
    required this.acceptLoanOffer,
    required this.acceptLoanOfferDate,
    required this.paymentStatus,
    required this.paymentAmount,
    required this.paymentDate,
    required this.paymentId,
    required this.paymentMade,
  });

  factory GetLoanByIdResponse.fromRawJson(String str) =>
      GetLoanByIdResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory GetLoanByIdResponse.fromJson(Map<String, dynamic> json) =>
      GetLoanByIdResponse(
        id: json["_id"],
        email: json["email"],
        reason: json["reason"],
        loanType: json["loanType"],
        amount: json["amount"],
        loanTenor: json["loanTenor"],
        interest: json["interest"],
        status: json["status"],
        approvalStatus: json["approvalStatus"],
        note: json["note"],
        userId: json["userId"],
        disbursedBy: json["disbursedBy"],
        repaymentScheduleDates: json["repaymentScheduleDates"] == null
            ? null
            : List<dynamic>.from(json["repaymentScheduleDates"].map((x) => x)),
        oldUser: json["oldUser"],
        oldId: json["oldId"],
        approvedBy: json["approvedBy"],
        paystackStatus: json["paystackStatus"],
        transferCode: json["transferCode"],
        referenceCode: json["referenceCode"],
        merchantBusinessName: json["merchantBusinessName"],
        redirectUrl: json["redirectUrl"],
        authorizationCode: json["authorizationCode"],
        reference: json["reference"],
        accessCode: json["accessCode"],
        merchantAccountNumber: json["merchantAccountNumber"],
        merchantEmail: json["merchantEmail"],
        merchantPhoneNumber: json["merchantPhoneNumber"],
        customId: json["customId"],
        createdAt: DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        dateOfApproval: json["dateOfApproval"] == null
            ? null
            : DateTime.tryParse(json["dateOfApproval"]),
        monthlyRepaymentAmount: json["monthlyRepaymentAmount"],
        numberOfRepayments: json["numberOfRepayments"],
        paybackDate: json["paybackDate"] == null
            ? null
            : DateTime.tryParse(json["paybackDate"]),
        totalInterestAmount: json["totalInterestAmount"],
        totalrepaymentAmount: json["totalrepaymentAmount"],
        underwriterNote: json["underwriterNote"],
        acceptLoanOffer: json["acceptLoanOffer"],
        acceptLoanOfferDate: json["acceptLoanOfferDate"] == null
            ? null
            : DateTime.tryParse(json["acceptLoanOfferDate"]),
        paymentStatus: json["paymentStatus"] == null
            ? []
            : List<dynamic>.from(json["paymentStatus"]),
        paymentAmount: json["paymentAmount"] == null
            ? []
            : List<dynamic>.from(json["paymentAmount"]),
        paymentDate: json["paymentDate"] == null
            ? []
            : List<dynamic>.from(json["paymentDate"]),
        paymentId: json["paymentId"] == null
            ? []
            : List<dynamic>.from(json["paymentId"]),
        paymentMade: json["paymentMade"] == null
            ? []
            : List<dynamic>.from(json["paymentMade"]),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "email": email,
        "reason": reason,
        "loanType": loanType,
        "amount": amount,
        "loanTenor": loanTenor,
        "interest": interest,
        "status": status,
        "approvalStatus": approvalStatus,
        "note": note,
        "userId": userId,
        "disbursedBy": disbursedBy,
        "repaymentScheduleDates": repaymentScheduleDates == null
            ? null
            : List<dynamic>.from(repaymentScheduleDates!.map((x) => x)),
        "oldUser": oldUser,
        "oldId": oldId,
        "approvedBy": approvedBy,
        "paystackStatus": paystackStatus,
        "transferCode": transferCode,
        "referenceCode": referenceCode,
        "merchantBusinessName": merchantBusinessName,
        "redirectUrl": redirectUrl,
        "authorizationCode": authorizationCode,
        "reference": reference,
        "accessCode": accessCode,
        "merchantAccountNumber": merchantAccountNumber,
        "merchantEmail": merchantEmail,
        "merchantPhoneNumber": merchantPhoneNumber,
        "customId": customId,
        "createdAt": createdAt.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "dateOfApproval": dateOfApproval?.toIso8601String(),
        "monthlyRepaymentAmount": monthlyRepaymentAmount,
        "numberOfRepayments": numberOfRepayments,
        "paybackDate": paybackDate?.toIso8601String(),
        "totalInterestAmount": totalInterestAmount,
        "totalrepaymentAmount": totalrepaymentAmount,
        "underwriterNote": underwriterNote,
        "acceptLoanOffer": acceptLoanOffer,
        "acceptLoanOfferDate": acceptLoanOfferDate?.toIso8601String(),
        "paymentStatus": List<dynamic>.from(paymentStatus.map((x) => x)),
        "paymentAmount": List<dynamic>.from(paymentAmount.map((x) => x)),
        "paymentDate": List<dynamic>.from(paymentDate.map((x) => x)),
        "paymentId": List<dynamic>.from(paymentId.map((x) => x)),
        "paymentMade": List<dynamic>.from(paymentMade.map((x) => x)),
      };
}
