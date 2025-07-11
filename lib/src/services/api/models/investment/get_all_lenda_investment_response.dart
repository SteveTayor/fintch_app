import "dart:convert";

class GetAllLendaInvestmentsPerUserResponse {
  final String? id;
  final String? userId;
  final String? firstName;
  final String? lastName;
  final int? walletIdNumber;
  final String? investmentType;
  final String? investmentTenor;
  final int? monthlyReturn;
  final double? dailyReturn;
  final double? totalReturn;
  final int? investmentAmount;
  final int? topUpAmount;
  final double? redemptionAmount;
  final String? transferCode;
  final String? referenceCode;
  final String? investmentStatus;
  final String? interestRate;
  final String? trackingId;
  final DateTime? expectedReturnDate;
  final String? otp;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? v;
  final String? redemptionStatus;
  final double? serviceCharge;
  final String? otpExpiryDate;

  GetAllLendaInvestmentsPerUserResponse({
    required this.id,
    required this.userId,
    required this.firstName,
    required this.lastName,
    required this.walletIdNumber,
    required this.investmentType,
    required this.investmentTenor,
    required this.monthlyReturn,
    required this.dailyReturn,
    required this.totalReturn,
    required this.investmentAmount,
    required this.topUpAmount,
    required this.redemptionAmount,
    required this.transferCode,
    required this.referenceCode,
    required this.investmentStatus,
    required this.interestRate,
    required this.trackingId,
    required this.expectedReturnDate,
    required this.otp,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
    required this.redemptionStatus,
    required this.serviceCharge,
    required this.otpExpiryDate,
  });

  factory GetAllLendaInvestmentsPerUserResponse.fromRawJson(String str) =>
      GetAllLendaInvestmentsPerUserResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory GetAllLendaInvestmentsPerUserResponse.fromJson(
          Map<String, dynamic> json) =>
      GetAllLendaInvestmentsPerUserResponse(
        id: json["_id"],
        userId: json["userId"],
        firstName: json["firstName"],
        lastName: json["lastName"],
        walletIdNumber: json["walletIdNumber"],
        investmentType: json["investmentType"],
        investmentTenor: json["investmentTenor"],
        monthlyReturn: json["monthlyReturn"],
        dailyReturn: json["dailyReturn"]?.toDouble(),
        totalReturn: json["totalReturn"]?.toDouble(),
        investmentAmount: json["investmentAmount"],
        topUpAmount: json["topUpAmount"],
        redemptionAmount: json["redemptionAmount"]?.toDouble(),
        transferCode: json["transferCode"],
        referenceCode: json["referenceCode"],
        investmentStatus: json["investmentStatus"],
        interestRate: json["interestRate"],
        trackingId: json["trackingId"],
        expectedReturnDate: json["expectedReturnDate"] == null
            ? null
            : DateTime.parse(json["expectedReturnDate"]),
        otp: json["otp"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        v: json["__v"],
        redemptionStatus: json["redemptionStatus"],
        serviceCharge: json["serviceCharge"]?.toDouble(),
        otpExpiryDate: json["otpExpiryDate"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "userId": userId,
        "firstName": firstName,
        "lastName": lastName,
        "walletIdNumber": walletIdNumber,
        "investmentType": investmentType,
        "investmentTenor": investmentTenor,
        "monthlyReturn": monthlyReturn,
        "dailyReturn": dailyReturn,
        "totalReturn": totalReturn,
        "investmentAmount": investmentAmount,
        "topUpAmount": topUpAmount,
        "redemptionAmount": redemptionAmount,
        "transferCode": transferCode,
        "referenceCode": referenceCode,
        "investmentStatus": investmentStatus,
        "interestRate": interestRate,
        "trackingId": trackingId,
        "expectedReturnDate": expectedReturnDate?.toIso8601String(),
        "otp": otp,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "__v": v,
        "redemptionStatus": redemptionStatus,
        "serviceCharge": serviceCharge,
        "otpExpiryDate": otpExpiryDate,
      };
}
