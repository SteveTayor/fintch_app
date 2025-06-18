import "dart:convert";

class ApplyForLoanResponse {
  final bool error;
  final ApplyForLoanResponseData data;
  final String message;

  ApplyForLoanResponse({
    required this.error,
    required this.data,
    required this.message,
  });

  factory ApplyForLoanResponse.fromRawJson(String str) =>
      ApplyForLoanResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ApplyForLoanResponse.fromJson(Map<String, dynamic> json) =>
      ApplyForLoanResponse(
        error: json["error"],
        data: ApplyForLoanResponseData.fromJson(json["data"]),
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "error": error,
        "data": data.toJson(),
        "message": message,
      };
}

class ApplyForLoanResponseData {
  final String email;
  final String reason;
  final String loanType;
  final int amount;
  final String loanTenor;
  final int interest;
  final String status;
  final String approvalStatus;
  final String note;
  final String userId;
  final dynamic disbursedBy;
  final List<dynamic> repaymentScheduleDates;
  final bool oldUser;
  final dynamic oldId;
  final dynamic approvedBy;
  final String paystackStatus;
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
  final String customId;
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int v;

  ApplyForLoanResponseData({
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
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  factory ApplyForLoanResponseData.fromRawJson(String str) =>
      ApplyForLoanResponseData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ApplyForLoanResponseData.fromJson(Map<String, dynamic> json) =>
      ApplyForLoanResponseData(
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
        repaymentScheduleDates:
            // ignore: avoid_dynamic_calls
            List<dynamic>.from(json["repaymentScheduleDates"].map((x) => x)),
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
        id: json["_id"],
        createdAt: DateTime.parse(json["createdAt"]),
        updatedAt: DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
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
        "repaymentScheduleDates":
            List<dynamic>.from(repaymentScheduleDates.map((x) => x)),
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
        "_id": id,
        "createdAt": createdAt.toIso8601String(),
        "updatedAt": updatedAt.toIso8601String(),
        "__v": v,
      };
}
