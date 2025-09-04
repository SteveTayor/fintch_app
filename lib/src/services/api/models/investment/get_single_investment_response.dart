// To parse this JSON data, do
//
//     final getSingleInvestmentResponse = getSingleInvestmentResponseFromJson(jsonString);

import "dart:convert";

GetSingleInvestmentResponse getSingleInvestmentResponseFromJson(String str) =>
    GetSingleInvestmentResponse.fromJson(json.decode(str));

String getSingleInvestmentResponseToJson(GetSingleInvestmentResponse data) =>
    json.encode(data.toJson());

class GetSingleInvestmentResponse {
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
  final dynamic transferCode;
  final dynamic referenceCode;
  final String? investmentStatus;
  final String? interestRate;
  final String? trackingId;
  final DateTime? expectedReturnDate;
  final String? otp;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? v;
  final String? otpExpiryDate;
  final String? redemptionStatus;
  final double? serviceCharge;

  GetSingleInvestmentResponse({
    this.id,
    this.userId,
    this.firstName,
    this.lastName,
    this.walletIdNumber,
    this.investmentType,
    this.investmentTenor,
    this.monthlyReturn,
    this.dailyReturn,
    this.totalReturn,
    this.investmentAmount,
    this.topUpAmount,
    this.redemptionAmount,
    this.transferCode,
    this.referenceCode,
    this.investmentStatus,
    this.interestRate,
    this.trackingId,
    this.expectedReturnDate,
    this.otp,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.otpExpiryDate,
    this.redemptionStatus,
    this.serviceCharge,
  });

  factory GetSingleInvestmentResponse.fromJson(Map<String, dynamic> json) {
    int? _parseInt(dynamic value) {
      if (value == null) return null;
      if (value is int) return value;
      if (value is String) return int.tryParse(value);
      return null;
    }

    double? _parseDouble(dynamic value) {
      if (value == null) return null;
      if (value is double) return value;
      if (value is int) return value.toDouble();
      if (value is String) return double.tryParse(value);
      return null;
    }

    DateTime? _parseDate(dynamic value) {
      if (value == null) return null;
      return DateTime.tryParse(value.toString());
    }

    return GetSingleInvestmentResponse(
      id: json["_id"],
      userId: json["userId"],
      firstName: json["firstName"],
      lastName: json["lastName"],
      walletIdNumber: _parseInt(json["walletIdNumber"]),
      investmentType: json["investmentType"],
      investmentTenor: json["investmentTenor"],
      monthlyReturn: json["monthlyReturn"],
      dailyReturn: _parseDouble(json["dailyReturn"]),
      totalReturn: _parseDouble(json["totalReturn"]),
      investmentAmount: json["investmentAmount"],
      topUpAmount: json["topUpAmount"],
      redemptionAmount: _parseDouble(json["redemptionAmount"]),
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
      otpExpiryDate: json["otpExpiryDate"],
      redemptionStatus: json["redemptionStatus"],
      serviceCharge: json["serviceCharge"] == null
          ? null
          : (json["serviceCharge"] as num).toDouble(),
    );
  }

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
        "otpExpiryDate": otpExpiryDate,
        "redemptionStatus": redemptionStatus,
        "serviceCharge": serviceCharge,
      };
}
