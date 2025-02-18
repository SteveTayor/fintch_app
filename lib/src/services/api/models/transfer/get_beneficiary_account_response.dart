import "dart:convert";

class GetBeneficiaryAccountResponse {
  final String? status;
  final String message;
  final BeneficiaryAccount? data;

  GetBeneficiaryAccountResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory GetBeneficiaryAccountResponse.fromRawJson(String str) =>
      GetBeneficiaryAccountResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory GetBeneficiaryAccountResponse.fromJson(Map<String, dynamic> json) =>
      GetBeneficiaryAccountResponse(
        status: json["status"],
        message: json["message"],
        data: json["data"] == null
            ? null
            : BeneficiaryAccount.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "data": data?.toJson(),
      };
}

class BeneficiaryAccount {
  final String name;
  final String clientId;
  final String bvn;
  final Account account;
  final String status;
  final String currency;
  final String bank;

  BeneficiaryAccount({
    required this.name,
    required this.clientId,
    required this.bvn,
    required this.account,
    required this.status,
    required this.currency,
    required this.bank,
  });

  factory BeneficiaryAccount.fromRawJson(String str) =>
      BeneficiaryAccount.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory BeneficiaryAccount.fromJson(Map<String, dynamic> json) =>
      BeneficiaryAccount(
        name: json["name"],
        clientId: json["clientId"],
        bvn: json["bvn"],
        account: Account.fromJson(json["account"]),
        status: json["status"],
        currency: json["currency"],
        bank: json["bank"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "clientId": clientId,
        "bvn": bvn,
        "account": account.toJson(),
        "status": status,
        "currency": currency,
        "bank": bank,
      };
}

class Account {
  final String id;
  final String number;

  Account({
    required this.id,
    required this.number,
  });

  factory Account.fromRawJson(String str) => Account.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Account.fromJson(Map<String, dynamic> json) => Account(
        id: json["id"],
        number: json["number"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "number": number,
      };
}
