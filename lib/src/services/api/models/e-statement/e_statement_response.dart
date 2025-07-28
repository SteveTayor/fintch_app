class GenerateEstatementResponse {
  final String? message;
  final bool? error;
  final List<Transaction>? transactions;

  GenerateEstatementResponse({
    this.message,
    this.error,
    this.transactions,
  });

  factory GenerateEstatementResponse.fromJson(Map<String, dynamic> json) =>
      GenerateEstatementResponse(
        message: json["message"],
        error: json["error"],
        transactions: json["transactions"] == null
            ? []
            : List<Transaction>.from(
                json["transactions"]!.map((x) => Transaction.fromJson(x)),
              ),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "error": error,
        "transactions": transactions == null
            ? []
            : List<dynamic>.from(transactions!.map((x) => x.toJson())),
      };
}

class Transaction {
  final String? id;
  final dynamic transactionRef;
  final String? fromWalletAccountNumber;
  final String? fromAccountName;
  final String? fromBankName;
  final String? toWalletAccountNumber;
  final String? toBankName;
  final String? toAccountName;
  final String? transactionType;
  final dynamic fromAccount;
  final dynamic toAccount;
  final dynamic reversalTransactionStatus;
  final dynamic reversalTransactionStatusMessage;
  final dynamic reversalTransactionRef;
  final int? debit;
  final int? credit;
  final int? initialBalance;
  final int? finalBalance;
  final String? narration;
  final String? transactionStatus;
  final String? transactionStatusMessage;
  final String? performedBy;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Transaction({
    this.id,
    this.transactionRef,
    this.fromWalletAccountNumber,
    this.fromAccountName,
    this.fromBankName,
    this.toWalletAccountNumber,
    this.toBankName,
    this.toAccountName,
    this.transactionType,
    this.fromAccount,
    this.toAccount,
    this.reversalTransactionStatus,
    this.reversalTransactionStatusMessage,
    this.reversalTransactionRef,
    this.debit,
    this.credit,
    this.initialBalance,
    this.finalBalance,
    this.narration,
    this.transactionStatus,
    this.transactionStatusMessage,
    this.performedBy,
    this.createdAt,
    this.updatedAt,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) => Transaction(
        id: json["_id"],
        transactionRef: json["transactionRef"],
        fromWalletAccountNumber: json["fromWalletAccountNumber"],
        fromAccountName: json["fromAccountName"],
        fromBankName: json["fromBankName"],
        toWalletAccountNumber: json["toWalletAccountNumber"],
        toBankName: json["toBankName"],
        toAccountName: json["toAccountName"],
        transactionType: json["transactionType"],
        fromAccount: json["fromAccount"],
        toAccount: json["toAccount"],
        reversalTransactionStatus: json["reversalTransactionStatus"],
        reversalTransactionStatusMessage:
            json["reversalTransactionStatusMessage"],
        reversalTransactionRef: json["reversalTransactionRef"],
        debit: json["debit"],
        credit: json["credit"],
        initialBalance: json["initialBalance"],
        finalBalance: json["finalBalance"],
        narration: json["narration"],
        transactionStatus: json["transactionStatus"],
        transactionStatusMessage: json["transactionStatusMessage"],
        performedBy: json["performedBy"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "transactionRef": transactionRef,
        "fromWalletAccountNumber": fromWalletAccountNumber,
        "fromAccountName": fromAccountName,
        "fromBankName": fromBankName,
        "toWalletAccountNumber": toWalletAccountNumber,
        "toBankName": toBankName,
        "toAccountName": toAccountName,
        "transactionType": transactionType,
        "fromAccount": fromAccount,
        "toAccount": toAccount,
        "reversalTransactionStatus": reversalTransactionStatus,
        "reversalTransactionStatusMessage": reversalTransactionStatusMessage,
        "reversalTransactionRef": reversalTransactionRef,
        "debit": debit,
        "credit": credit,
        "initialBalance": initialBalance,
        "finalBalance": finalBalance,
        "narration": narration,
        "transactionStatus": transactionStatus,
        "transactionStatusMessage": transactionStatusMessage,
        "performedBy": performedBy,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
      };
}
