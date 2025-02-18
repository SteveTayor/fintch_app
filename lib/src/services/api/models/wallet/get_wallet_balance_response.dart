import "dart:convert";

class GetWalletBalanceResponse {
  final String? status;
  final String message;
  final WalletBalance? walletBalance;

  GetWalletBalanceResponse({
    required this.status,
    required this.message,
    required this.walletBalance,
  });

  factory GetWalletBalanceResponse.fromRawJson(String str) =>
      GetWalletBalanceResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory GetWalletBalanceResponse.fromJson(Map<String, dynamic> json) =>
      GetWalletBalanceResponse(
        status: json["status"],
        message: json["message"],
        walletBalance:
            json["data"] == null ? null : WalletBalance.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "data": walletBalance?.toJson(),
      };
}

class WalletBalance {
  final String accountNo;
  final String accountBalance;
  final String accountId;
  final String client;
  final String clientId;
  final String savingsProductName;
  final String bvn;

  WalletBalance({
    required this.accountNo,
    required this.accountBalance,
    required this.accountId,
    required this.client,
    required this.clientId,
    required this.savingsProductName,
    required this.bvn,
  });

  factory WalletBalance.fromRawJson(String str) =>
      WalletBalance.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory WalletBalance.fromJson(Map<String, dynamic> json) => WalletBalance(
        accountNo: json["accountNo"],
        accountBalance: json["accountBalance"],
        accountId: json["accountId"],
        client: json["client"],
        clientId: json["clientId"],
        savingsProductName: json["savingsProductName"],
        bvn: json["bvn"],
      );

  Map<String, dynamic> toJson() => {
        "accountNo": accountNo,
        "accountBalance": accountBalance,
        "accountId": accountId,
        "client": client,
        "clientId": clientId,
        "savingsProductName": savingsProductName,
        "bvn": bvn,
      };
}
