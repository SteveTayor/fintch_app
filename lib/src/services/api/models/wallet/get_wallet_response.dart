import "dart:convert";

class GetWalletResponse {
  final String message;
  final bool error;
  final Data? data;

  GetWalletResponse({
    required this.message,
    required this.error,
    required this.data,
  });

  factory GetWalletResponse.fromRawJson(String str) =>
      GetWalletResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory GetWalletResponse.fromJson(Map<String, dynamic> json) =>
      GetWalletResponse(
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
  final AccountDetails accountDetails;

  Data({
    required this.wallet,
    required this.accountDetails,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        wallet: Wallet.fromJson(json["wallet"]),
        accountDetails: AccountDetails.fromJson(json["accountDetails"]),
      );

  Map<String, dynamic> toJson() => {
        "wallet": wallet.toJson(),
        "accountDetails": accountDetails.toJson(),
      };
}

class AccountDetails {
  final String? id;
  final String? userId;
  final String? firstName;
  final String? lastName;
  final String? phone;
  final String? address;
  final String? email;
  final String? bvn;
  final dynamic profilePicture;
  final String nextOfKinFullName;
  final dynamic nextOfKinEmail;
  final dynamic nextOfKinPhoneNumber;
  final dynamic nextOfKinAddress;
  final String? stateOfOrigin;
  final String? nin;
  final bool? blacklist;
  final String? doa;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int v;

  AccountDetails({
    required this.id,
    required this.userId,
    required this.firstName,
    required this.lastName,
    required this.phone,
    required this.address,
    required this.email,
    required this.bvn,
    required this.profilePicture,
    required this.nextOfKinFullName,
    required this.nextOfKinEmail,
    required this.nextOfKinPhoneNumber,
    required this.nextOfKinAddress,
    required this.stateOfOrigin,
    required this.nin,
    required this.blacklist,
    required this.doa,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  factory AccountDetails.fromRawJson(String str) =>
      AccountDetails.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AccountDetails.fromJson(Map<String, dynamic> json) => AccountDetails(
        id: json["_id"],
        userId: json["userId"],
        firstName: json["firstName"],
        lastName: json["lastName"],
        phone: json["phone"],
        address: json["address"],
        email: json["email"],
        bvn: json["bvn"],
        profilePicture: json["profilePicture"],
        nextOfKinFullName: json["nextOfKinFullName"],
        nextOfKinEmail: json["nextOfKinEmail"],
        nextOfKinPhoneNumber: json["nextOfKinPhoneNumber"],
        nextOfKinAddress: json["nextOfKinAddress"],
        stateOfOrigin: json["stateOfOrigin"],
        nin: json["nin"],
        blacklist: json["blacklist"],
        doa: json["doa"],
        createdAt: DateTime.parse(json["createdAt"]),
        updatedAt: DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "userId": userId,
        "firstName": firstName,
        "lastName": lastName,
        "phone": phone,
        "address": address,
        "email": email,
        "bvn": bvn,
        "profilePicture": profilePicture,
        "nextOfKinFullName": nextOfKinFullName,
        "nextOfKinEmail": nextOfKinEmail,
        "nextOfKinPhoneNumber": nextOfKinPhoneNumber,
        "nextOfKinAddress": nextOfKinAddress,
        "stateOfOrigin": stateOfOrigin,
        "nin": nin,
        "blacklist": blacklist,
        "doa": doa,
        "createdAt": createdAt.toIso8601String(),
        "updatedAt": updatedAt.toIso8601String(),
        "__v": v,
      };
}

class Wallet {
  final String accountInfoId;
  final String walletIdAccountNumber;
  final String userId;
  final String availableBalance;
  final String overDraftLimit;
  final String creditLimit;
  final String debitLimit;
  final String ledgerBalance;
  final bool pnd;
  final bool pnc;
  final bool active;
  final bool interBank;
  final String type;
  final int dailyTransactionLimit;
  final int transactionLimit;
  final int transactionDailyCount;
  final String banker;
  final dynamic pocketId;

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
    required this.dailyTransactionLimit,
    required this.transactionLimit,
    required this.transactionDailyCount,
    required this.banker,
    required this.pocketId,
  });

  factory Wallet.fromRawJson(String str) => Wallet.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Wallet.fromJson(Map<String, dynamic> json) => Wallet(
        accountInfoId: json["accountInfoId"],
        walletIdAccountNumber: json["walletIdAccountNumber"],
        userId: json["userId"],
        availableBalance: json["availableBalance"],
        overDraftLimit: json["overDraftLimit"],
        creditLimit: json["creditLimit"],
        debitLimit: json["debitLimit"],
        ledgerBalance: json["ledgerBalance"],
        pnd: json["PND"],
        pnc: json["PNC"],
        active: json["active"],
        interBank: json["interBank"],
        type: json["type"],
        dailyTransactionLimit: json["dailyTransactionLimit"],
        transactionLimit: json["transactionLimit"],
        transactionDailyCount: json["transactionDailyCount"],
        banker: json["banker"],
        pocketId: json["pocketId"],
      );

  Map<String, dynamic> toJson() => {
        "accountInfoId": accountInfoId,
        "walletIdAccountNumber": walletIdAccountNumber,
        "userId": userId,
        "availableBalance": availableBalance,
        "overDraftLimit": overDraftLimit,
        "creditLimit": creditLimit,
        "debitLimit": debitLimit,
        "ledgerBalance": ledgerBalance,
        "PND": pnd,
        "PMC": pnc,
        "active": active,
        "interBank": interBank,
        "type": type,
        "dailyTransactionLimit": dailyTransactionLimit,
        "transactionLimit": transactionLimit,
        "transactionDailyCount": transactionDailyCount,
        "banker": banker,
        "pocketId": pocketId,
      };
}
