// To parse this JSON data, do
//
//     final getAllUserBeneficiaryResponse = getAllUserBeneficiaryResponseFromJson(jsonString);

import 'dart:convert';

import "../transfer/get_beneficiary_account_response.dart";

List<GetAllUserBeneficiaryResponse> getAllUserBeneficiaryResponseFromJson(
        String str) =>
    List<GetAllUserBeneficiaryResponse>.from(
        json.decode(str).map((x) => GetAllUserBeneficiaryResponse.fromJson(x)));

String getAllUserBeneficiaryResponseToJson(
        List<GetAllUserBeneficiaryResponse> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class GetAllUserBeneficiaryResponse {
  final String? id;
  final String? userId;
  final String? beneficiaryAccountName;
  final String? beneficiaryAccountNumber;
  final String? beneficiaryBankCode;
  final String? beneficiaryBankName;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? v;

  GetAllUserBeneficiaryResponse({
    this.id,
    this.userId,
    this.beneficiaryAccountName,
    this.beneficiaryAccountNumber,
    this.beneficiaryBankCode,
    this.beneficiaryBankName,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory GetAllUserBeneficiaryResponse.fromJson(Map<String, dynamic> json) =>
      GetAllUserBeneficiaryResponse(
        id: json["_id"],
        userId: json["userId"],
        beneficiaryAccountName: json["beneficiaryAccountName"],
        beneficiaryAccountNumber: json["beneficiaryAccountNumber"],
        beneficiaryBankCode: json["beneficiaryBankCode"],
        beneficiaryBankName: json["beneficiaryBankName"],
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
        "beneficiaryAccountName": beneficiaryAccountName,
        "beneficiaryAccountNumber": beneficiaryAccountNumber,
        "beneficiaryBankCode": beneficiaryBankCode,
        "beneficiaryBankName": beneficiaryBankName,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}

extension GetAllUserBeneficiaryResponseExtension
    on GetAllUserBeneficiaryResponse {
  BeneficiaryAccount toBeneficiaryAccount() {
    return BeneficiaryAccount(
      account: Account(
        id: id ?? "",
        number: beneficiaryAccountNumber ?? "",
      ),
      name: beneficiaryAccountName ?? "",
      bank: beneficiaryBankName ?? "",
      // bankCode: beneficiaryBankCode,
      status: "",
      clientId: userId ?? "NaN",
      currency: "",
      bvn: "", // Adjust if BVN is available in the response
    );
  }
}
