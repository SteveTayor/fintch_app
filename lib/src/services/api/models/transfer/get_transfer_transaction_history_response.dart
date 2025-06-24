// ignore_for_file: avoid_dynamic_calls

import "dart:convert";

class GetTransferTransactionHistoryResponse {
  final String message;
  final bool error;
  final TransferTransactions transactions;

  GetTransferTransactionHistoryResponse({
    required this.message,
    required this.error,
    required this.transactions,
  });

  factory GetTransferTransactionHistoryResponse.fromRawJson(String str) =>
      GetTransferTransactionHistoryResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory GetTransferTransactionHistoryResponse.fromJson(
    Map<String, dynamic> json,
  ) =>
      GetTransferTransactionHistoryResponse(
        message: json["message"],
        error: json["error"],
        transactions: TransferTransactions.fromJson(json["transactions"]),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "error": error,
        "transactions": transactions.toJson(),
      };
}

class TransferTransactions {
  final int maxPages;
  final List<TransferTransaction> transaction;

  TransferTransactions({
    required this.maxPages,
    required this.transaction,
  });

  factory TransferTransactions.fromRawJson(String str) =>
      TransferTransactions.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory TransferTransactions.fromJson(Map<String, dynamic> json) =>
      TransferTransactions(
        maxPages: json["maxPages"],
        transaction: List<TransferTransaction>.from(
          json["transaction"].map((x) => TransferTransaction.fromJson(x)),
        ),
      );

  Map<String, dynamic> toJson() => {
        "maxPages": maxPages,
        "transaction": List<dynamic>.from(transaction.map((x) => x.toJson())),
      };
}

class TransferTransaction {
  final String id;
  final String transactionRef;
  final dynamic fromAccountName;
  final dynamic fromBankName;
  final dynamic toBankName;
  final dynamic toAccountName;
  final String transactionType;
  final String? fromAccount;
  final String? toAccount;
  final String? debit;
  final String? credit;
  final String initialBalance;
  final String finalBalance;
  final String narration;
  final String transactionStatus;
  final DateTime createdAt;
  final DateTime updatedAt;

  TransferTransaction({
    required this.id,
    required this.transactionRef,
    required this.fromAccountName,
    required this.fromBankName,
    required this.toBankName,
    required this.toAccountName,
    required this.transactionType,
    required this.fromAccount,
    required this.toAccount,
    required this.debit,
    required this.credit,
    required this.initialBalance,
    required this.finalBalance,
    required this.narration,
    required this.transactionStatus,
    required this.createdAt,
    required this.updatedAt,
  });

  factory TransferTransaction.fromRawJson(String str) =>
      TransferTransaction.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory TransferTransaction.fromJson(Map<String, dynamic> json) =>
      TransferTransaction(
        id: json["_id"],
        transactionRef: json["transactionRef"],
        fromAccountName: json["fromAccountName"],
        fromBankName: json["fromBankName"],
        toBankName:
            json["toBankName"] == null ? null : json["toBankName"].toString(),
        toAccountName: json["toAccountName"] == null
            ? null
            : json["toAccountName"].toString(),
        transactionType: json["transactionType"],
        fromAccount: json["fromAccount"],
        toAccount: json["toAccount"],
        debit: json["debit"],
        credit: json["credit"],
        initialBalance: json["initialBalance"],
        finalBalance: json["finalBalance"],
        narration: json["narration"],
        transactionStatus: json["transactionStatus"],
        createdAt: DateTime.parse(json["createdAt"]),
        updatedAt: DateTime.parse(json["updatedAt"]),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "transactionRef": transactionRef,
        "fromAccountName": fromAccountName,
        "fromBankName": fromBankName,
        "toBankName": toBankName,
        "toAccountName": toAccountName,
        "transactionType": transactionType,
        "fromAccount": fromAccount,
        "toAccount": toAccount,
        "debit": debit,
        "credit": credit,
        "initialBalance": initialBalance,
        "finalBalance": finalBalance,
        "narration": narration,
        "transactionStatus": transactionStatus,
        "createdAt": createdAt.toIso8601String(),
        "updatedAt": updatedAt.toIso8601String(),
      };
}
