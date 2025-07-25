import "dart:convert";

class TransferRequest {
  final String fromAccount;
  final String uniqueSenderAccountId;
  final String fromClientId;
  final String fromClient;
  final String fromSavingsId;
  final String fromBvn;
  final String toClientId;
  final String toClient;
  final String toSavingsId;
  final String toSession;
  final String toBvn;
  final String toAccount;
  final String toBank;
  final String amount;
  final String remark;
  final String transferType;
  final String reference;
  final TransferMetadata metaData;
  final bool saveBeneficiary;

  TransferRequest({
    required this.fromAccount,
    required this.uniqueSenderAccountId,
    required this.fromClientId,
    required this.fromClient,
    required this.fromSavingsId,
    required this.fromBvn,
    required this.toClientId,
    required this.toClient,
    required this.toSavingsId,
    required this.toSession,
    required this.toBvn,
    required this.toAccount,
    required this.toBank,
    required this.amount,
    required this.remark,
    required this.transferType,
    required this.reference,
    required this.metaData,
    this.saveBeneficiary = false,
  });

  factory TransferRequest.fromRawJson(String str) =>
      TransferRequest.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory TransferRequest.fromJson(Map<String, dynamic> json) =>
      TransferRequest(
        fromAccount: json["fromAccount"],
        uniqueSenderAccountId: json["uniqueSenderAccountId"],
        fromClientId: json["fromClientId"],
        fromClient: json["fromClient"],
        fromSavingsId: json["fromSavingsId"],
        fromBvn: json["fromBvn"],
        toClientId: json["toClientId"],
        toClient: json["toClient"],
        toSavingsId: json["toSavingsId"],
        toSession: json["toSession"],
        toBvn: json["toBvn"],
        toAccount: json["toAccount"],
        toBank: json["toBank"],
        amount: json["amount"],
        remark: json["remark"],
        transferType: json["transferType"],
        reference: json["reference"],
        metaData: TransferMetadata.fromJson(json["metaData"]),
        saveBeneficiary: json["saveBeneficiary"],
      );

  Map<String, dynamic> toJson() => {
        "fromAccount": fromAccount,
        "uniqueSenderAccountId": uniqueSenderAccountId,
        "fromClientId": fromClientId,
        "fromClient": fromClient,
        "fromSavingsId": fromSavingsId,
        "fromBvn": fromBvn,
        "toClientId": toClientId,
        "toClient": toClient,
        "toSavingsId": toSavingsId,
        "toSession": toSession,
        "toBvn": toBvn,
        "toAccount": toAccount,
        "toBank": toBank,
        "amount": amount,
        "remark": remark,
        "transferType": transferType,
        "reference": reference,
        "metaData": metaData.toJson(),
        "saveBeneficiary": saveBeneficiary,
      };
}

class TransferMetadata {
  final String userId;
  final String transactionPin;

  TransferMetadata({
    required this.userId,
    required this.transactionPin,
  });

  factory TransferMetadata.fromRawJson(String str) =>
      TransferMetadata.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory TransferMetadata.fromJson(Map<String, dynamic> json) =>
      TransferMetadata(
        userId: json["userId"],
        transactionPin: json["transactionPin"],
      );

  Map<String, dynamic> toJson() => {
        "userId": userId,
        "transactionPin": transactionPin,
      };
}
