// To parse this JSON data, do
//
//     final getAllTransactionsResponse = getAllTransactionsResponseFromJson(jsonString);

import 'dart:convert';

GetAllTransactionsResponse getAllTransactionsResponseFromJson(String str) =>
    GetAllTransactionsResponse.fromJson(json.decode(str));

String getAllTransactionsResponseToJson(GetAllTransactionsResponse data) =>
    json.encode(data.toJson());

class GetAllTransactionsResponse {
  String message;
  bool error;
  List<AllTransaction> transactions;

  GetAllTransactionsResponse({
    required this.message,
    required this.error,
    required this.transactions,
  });

  factory GetAllTransactionsResponse.fromJson(Map<String, dynamic> json) =>
      GetAllTransactionsResponse(
        message: json["message"],
        error: json["error"],
        transactions: List<AllTransaction>.from(
            json["transactions"].map((x) => AllTransaction.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "error": error,
        "transactions": List<dynamic>.from(transactions.map((x) => x.toJson())),
      };
}

class AllTransaction {
  String? id;
  String? fromWalletAccountNumber;
  String? fromAccountName;
  String? fromBankName;
  String? toWalletAccountNumber;
  String? toBankName;
  String? toAccountName;
  String? transactionType;
  dynamic credit;
  double? debit; // changed from int? to double?
  double? initialBalance; // changed from int? to double?
  double? finalBalance;
  String? narration;
  String? transactionStatus;
  String? transactionStatusMessage;
  int transferFee;
  String reversalRequestStatus;
  dynamic reversalRequestByAdmin;
  dynamic reversalRequestDate;
  dynamic reversalApprovedByAdmin;
  dynamic reversalApprovalDate;
  String transactionReference;
  String? performedBy;
  DateTime createdAt;
  DateTime updatedAt;
  int v;
  Metadata? metadata;
  String? transactionRef;
  String? fromAccount;
  String? toAccount;

  AllTransaction({
    required this.id,
    required this.fromWalletAccountNumber,
    required this.fromAccountName,
    required this.fromBankName,
    required this.toWalletAccountNumber,
    required this.toBankName,
    required this.toAccountName,
    required this.transactionType,
    required this.credit,
    required this.debit,
    required this.initialBalance,
    required this.finalBalance,
    required this.narration,
    required this.transactionStatus,
    required this.transactionStatusMessage,
    required this.transferFee,
    required this.reversalRequestStatus,
    required this.reversalRequestByAdmin,
    required this.reversalRequestDate,
    required this.reversalApprovedByAdmin,
    required this.reversalApprovalDate,
    required this.transactionReference,
    required this.performedBy,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
    required this.metadata,
    required this.transactionRef,
    required this.fromAccount,
    required this.toAccount,
  });

  factory AllTransaction.fromJson(Map<String, dynamic> json) {
    double parseDouble(dynamic x) {
      if (x == null) return 0.0;
      if (x is double) return x;
      if (x is int) return x.toDouble();
      if (x is String) return double.tryParse(x) ?? 0.0;
      return 0.0;
    }

    int parseInt(dynamic x) {
      if (x == null) return 0;
      if (x is int) return x;
      if (x is double) return x.toInt();
      if (x is String)
        return int.tryParse(x) ?? (double.tryParse(x)?.toInt() ?? 0);
      return 0;
    }

    try {
      return AllTransaction(
        id: json["_id"] ?? '',
        fromWalletAccountNumber: json["fromWalletAccountNumber"] ?? '',
        fromAccountName: json["fromAccountName"] ?? '',
        fromBankName: json["fromBankName"] ?? '',
        toWalletAccountNumber: json["toWalletAccountNumber"] ?? '',
        toBankName: json["toBankName"] ?? '',
        toAccountName: json["toAccountName"] ?? '',
        transactionType: json["transactionType"] ?? '',
        credit: json["credit"],
        debit: json["debit"] != null ? parseDouble(json["debit"]) : 0.0,
        initialBalance: parseDouble(json["initialBalance"]),
        finalBalance: parseDouble(json["finalBalance"]),
        narration: json["narration"] ?? '',
        transactionStatus: json["transactionStatus"] ?? '',
        transactionStatusMessage: json["transactionStatusMessage"] ?? '',
        transferFee: json["transferFee"] ?? 0,
        reversalRequestStatus: json["reversalRequestStatus"] ?? '',
        reversalRequestByAdmin: json["reversalRequestByAdmin"],
        reversalRequestDate: json["reversalRequestDate"],
        reversalApprovedByAdmin: json["reversalApprovedByAdmin"],
        reversalApprovalDate: json["reversalApprovalDate"],
        transactionReference: json["transactionReference"] ?? '',
        performedBy: json["performedBy"] ?? '',
        createdAt: json["createdAt"] != null
            ? DateTime.parse(json["createdAt"])
            : DateTime.now(),
        updatedAt: json["updatedAt"] != null
            ? DateTime.parse(json["updatedAt"])
            : DateTime.now(),
        v: json["__v"] ?? 0,
        metadata: json["metadata"] != null
            ? Metadata.fromJson(json["metadata"])
            : null,
        transactionRef: json["transactionRef"] ?? '',
        fromAccount: json["fromAccount"] ?? '',
        toAccount: json["toAccount"] ?? '',
      );
    } catch (e, stack) {
      print('❌ Error in AllTransaction.fromJson: $e');
      print('❌ Failed JSON: $json');
      print('❌ Stack: $stack');
      rethrow;
    }
  }

  Map<String, dynamic> toJson() => {
        "_id": id,
        "fromWalletAccountNumber": fromWalletAccountNumber,
        "fromAccountName": fromAccountName,
        "fromBankName": fromBankName,
        "toWalletAccountNumber": toWalletAccountNumber,
        "toBankName": toBankName,
        "toAccountName": toAccountName,
        "transactionType": transactionType,
        "credit": credit,
        "debit": debit,
        "initialBalance": initialBalance,
        "finalBalance": finalBalance,
        "narration": narration,
        "transactionStatus": transactionStatus,
        "transactionStatusMessage": transactionStatusMessage,
        "transferFee": transferFee,
        "reversalRequestStatus": reversalRequestStatus,
        "reversalRequestByAdmin": reversalRequestByAdmin,
        "reversalRequestDate": reversalRequestDate,
        "reversalApprovedByAdmin": reversalApprovedByAdmin,
        "reversalApprovalDate": reversalApprovalDate,
        "transactionReference": transactionReference,
        "performedBy": performedBy,
        "createdAt": createdAt.toIso8601String(),
        "updatedAt": updatedAt.toIso8601String(),
        "__v": v,
        "metadata": metadata?.toJson(),
        "transactionRef": transactionRef,
        "fromAccount": fromAccount,
        "toAccount": toAccount,
      };
}

class Metadata {
  String? txnId;
  String? sessionId;
  String? reference;

  Metadata({
    required this.txnId,
    required this.sessionId,
    required this.reference,
  });

  factory Metadata.fromJson(Map<String, dynamic> json) => Metadata(
        txnId: json["txnId"] ?? "",
        sessionId: json["sessionId"] ?? "",
        reference: json["reference"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "txnId": txnId,
        "sessionId": sessionId,
        "reference": reference,
      };
}
