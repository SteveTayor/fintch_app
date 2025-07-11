import "dart:convert";

class TransferResponse {
  final String message;
  final dynamic error;
  final TransferResponseData? transferResponseData;

  TransferResponse({
    required this.message,
    required this.error,
    required this.transferResponseData,
  });

  factory TransferResponse.fromRawJson(String str) =>
      TransferResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory TransferResponse.fromJson(Map<String, dynamic> json) =>
      TransferResponse(
        message: json["message"],
        error: json["error"],
        transferResponseData: json["data"] == null
            ? null
            : TransferResponseData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "error": error,
        "data": transferResponseData?.toJson(),
      };
}

class TransferResponseData {
  final Wallet wallet;

  TransferResponseData({
    required this.wallet,
  });

  factory TransferResponseData.fromRawJson(String str) =>
      TransferResponseData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory TransferResponseData.fromJson(Map<String, dynamic> json) =>
      TransferResponseData(
        wallet: Wallet.fromJson(json["wallet"]),
      );

  Map<String, dynamic> toJson() => {
        "wallet": wallet.toJson(),
      };
}

class Wallet {
  final String id;
  final String fromWalletAccountNumber;
  final String fromAccountName;
  final String fromBankName;
  final String toWalletAccountNumber;
  final dynamic toBankName;
  final dynamic toAccountName;
  final String transactionType;
  final dynamic credit;
  final int debit;
  final int initialBalance;
  final int finalBalance;
  final String narration;
  final String transactionStatus;
  final String transactionStatusMessage;
  final int transferFee;
  final String? reversalRequestStatus;
  final dynamic reversalRequestByAdmin;
  final dynamic reversalRequestDate;
  final dynamic reversalApprovedByAdmin;
  final dynamic reversalApprovalDate;
  final String? transactionReference;
  final String? performedBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int v;
  final Metadata? metadata;

  Wallet({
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
  });

  factory Wallet.fromRawJson(String str) => Wallet.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Wallet.fromJson(Map<String, dynamic> json) => Wallet(
        id: json["_id"],
        fromWalletAccountNumber: json["fromWalletAccountNumber"],
        fromAccountName: json["fromAccountName"],
        fromBankName: json["fromBankName"],
        toWalletAccountNumber: json["toWalletAccountNumber"],
        toBankName:
            json["toBankName"] == null ? null : json["toBankName"].toString(),
        toAccountName: json["toAccountName"] == null
            ? null
            : json["toAccountName"].toString(),
        transactionType: json["transactionType"],
        credit: json["credit"],
        debit: json["debit"],
        initialBalance: json["initialBalance"],
        finalBalance: json["finalBalance"],
        narration: json["narration"],
        transactionStatus: json["transactionStatus"],
        transactionStatusMessage: json["transactionStatusMessage"],
        transferFee: json["transferFee"],
        reversalRequestStatus: json["reversalRequestStatus"],
        reversalRequestByAdmin: json["reversalRequestByAdmin"],
        reversalRequestDate: json["reversalRequestDate"],
        reversalApprovedByAdmin: json["reversalApprovedByAdmin"],
        reversalApprovalDate: json["reversalApprovalDate"],
        transactionReference: json["transactionReference"],
        performedBy: json["performedBy"],
        createdAt: DateTime.parse(json["createdAt"]),
        updatedAt: DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        metadata: json["metadata"] == null
            ? null
            : Metadata.fromJson(json["metadata"]),
      );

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
      };
}

class Metadata {
  final String txnId;

  Metadata({
    required this.txnId,
  });

  factory Metadata.fromRawJson(String str) =>
      Metadata.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Metadata.fromJson(Map<String, dynamic> json) => Metadata(
        txnId: json["txnId"],
      );

  Map<String, dynamic> toJson() => {
        "txnId": txnId,
      };
}
