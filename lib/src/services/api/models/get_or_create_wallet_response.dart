import "dart:convert";

class GetOrCreateWalletResponse {
  final String message;
  final bool error;
  final Data? data;

  GetOrCreateWalletResponse({
    required this.message,
    required this.error,
    required this.data,
  });

  factory GetOrCreateWalletResponse.fromRawJson(String str) =>
      GetOrCreateWalletResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory GetOrCreateWalletResponse.fromJson(Map<String, dynamic> json) =>
      GetOrCreateWalletResponse(
        message: json["message"],
        error: json["error"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "error": error,
        "data": data?.toJson(),
      };
}

class Data {
  final Wallet wallet;

  Data({
    required this.wallet,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        wallet: Wallet.fromJson(json["wallet"]),
      );

  Map<String, dynamic> toJson() => {
        "wallet": wallet.toJson(),
      };
}

class Wallet {
  final String accountInfoId;
  final String walletIdAccountNumber;
  final String userId;
  final AvailableBalance availableBalance;
  final AvailableBalance overDraftLimit;
  final AvailableBalance creditLimit;
  final AvailableBalance debitLimit;
  final AvailableBalance ledgerBalance;
  final bool pnd;
  final bool pnc;
  final bool active;
  final bool interBank;
  final String type;
  final int transactionDailyCount;
  final int dailyTransactionLimit;
  final int transactionLimit;
  final String banker;
  final dynamic pocketId;
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int v;

  Wallet({
    required this.accountInfoId,
    required this.walletIdAccountNumber,
    required this.userId,
    required this.availableBalance,
    required this.overDraftLimit,
    required this.creditLimit,
    required this.debitLimit,
    required this.ledgerBalance,
    required this.pnd,
    required this.pnc,
    required this.active,
    required this.interBank,
    required this.type,
    required this.transactionDailyCount,
    required this.dailyTransactionLimit,
    required this.transactionLimit,
    required this.banker,
    required this.pocketId,
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  factory Wallet.fromRawJson(String str) => Wallet.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Wallet.fromJson(Map<String, dynamic> json) => Wallet(
        accountInfoId: json["accountInfoId"],
        walletIdAccountNumber: json["walletIdAccountNumber"],
        userId: json["userId"],
        availableBalance: AvailableBalance.fromJson(json["availableBalance"]),
        overDraftLimit: AvailableBalance.fromJson(json["overDraftLimit"]),
        creditLimit: AvailableBalance.fromJson(json["creditLimit"]),
        debitLimit: AvailableBalance.fromJson(json["debitLimit"]),
        ledgerBalance: AvailableBalance.fromJson(json["ledgerBalance"]),
        pnd: json["PND"],
        pnc: json["PNC"],
        active: json["active"],
        interBank: json["interBank"],
        type: json["type"],
        transactionDailyCount: json["transactionDailyCount"],
        dailyTransactionLimit: json["dailyTransactionLimit"],
        transactionLimit: json["transactionLimit"],
        banker: json["banker"],
        pocketId: json["pocketId"],
        id: json["_id"],
        createdAt: DateTime.parse(json["createdAt"]),
        updatedAt: DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "accountInfoId": accountInfoId,
        "walletIdAccountNumber": walletIdAccountNumber,
        "userId": userId,
        "availableBalance": availableBalance.toJson(),
        "overDraftLimit": overDraftLimit.toJson(),
        "creditLimit": creditLimit.toJson(),
        "debitLimit": debitLimit.toJson(),
        "ledgerBalance": ledgerBalance.toJson(),
        "PND": pnd,
        "PNC": pnc,
        "active": active,
        "interBank": interBank,
        "type": type,
        "transactionDailyCount": transactionDailyCount,
        "dailyTransactionLimit": dailyTransactionLimit,
        "transactionLimit": transactionLimit,
        "banker": banker,
        "pocketId": pocketId,
        "_id": id,
        "createdAt": createdAt.toIso8601String(),
        "updatedAt": updatedAt.toIso8601String(),
        "__v": v,
      };
}

class AvailableBalance {
  final String numberDecimal;

  AvailableBalance({
    required this.numberDecimal,
  });

  factory AvailableBalance.fromRawJson(String str) =>
      AvailableBalance.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AvailableBalance.fromJson(Map<String, dynamic> json) =>
      AvailableBalance(
        numberDecimal: json["\u0024numberDecimal"],
      );

  Map<String, dynamic> toJson() => {
        "\u0024numberDecimal": numberDecimal,
      };
}
