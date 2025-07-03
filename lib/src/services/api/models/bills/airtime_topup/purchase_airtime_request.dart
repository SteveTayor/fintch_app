// To parse this JSON data, do
//
//     final purchaseAirtimeRequest = purchaseAirtimeRequestFromJson(jsonString);

import 'dart:convert';

PurchaseAirtimeRequest purchaseAirtimeRequestFromJson(String str) =>
    PurchaseAirtimeRequest.fromJson(json.decode(str));

String purchaseAirtimeRequestToJson(PurchaseAirtimeRequest data) =>
    json.encode(data.toJson());

class PurchaseAirtimeRequest {
  final String? version;
  final String? command;
  final int? purchaseAirtimeRequestOperator;
  final String? fromWalletIdAccountNumber;
  final String? serviceType;
  final String? amount;
  final String? msisdn;
  final String? transactionPin;
  final String? id;

  PurchaseAirtimeRequest({
    this.version,
    this.command,
    this.purchaseAirtimeRequestOperator,
    this.fromWalletIdAccountNumber,
    this.serviceType,
    this.amount,
    this.msisdn,
    this.transactionPin,
    this.id,
  });

  factory PurchaseAirtimeRequest.fromJson(Map<String, dynamic> json) =>
      PurchaseAirtimeRequest(
        version: json["version"],
        command: json["command"],
        purchaseAirtimeRequestOperator: json["operator"],
        fromWalletIdAccountNumber: json["fromWalletIdAccountNumber"],
        serviceType: json["serviceType"],
        amount: json["amount"],
        msisdn: json["msisdn"],
        transactionPin: json["transactionPin"],
        id: json["id"],
      );

  Map<String, dynamic> toJson() => {
        "version": version,
        "command": command,
        "operator": purchaseAirtimeRequestOperator,
        "fromWalletIdAccountNumber": fromWalletIdAccountNumber,
        "serviceType": serviceType,
        "amount": amount,
        "msisdn": msisdn,
        "transactionPin": transactionPin,
        "id": id,
      };
}
