import "dart:convert";

class GetSenderAccountResponse {
  final String? status;
  final String message;
  final SenderAccount? data;

  GetSenderAccountResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory GetSenderAccountResponse.fromRawJson(String str) =>
      GetSenderAccountResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory GetSenderAccountResponse.fromJson(Map<String, dynamic> json) =>
      GetSenderAccountResponse(
        status: json["status"],
        message: json["message"],
        data:
            json["data"] == null ? null : SenderAccount.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "data": data?.toJson(),
      };
}

class SenderAccount {
  final String accountNo;
  final String accountBalance;
  final String accountId;
  final String client;
  final String clientId;
  final String savingsProductName;
  final String bvn;

  SenderAccount({
    required this.accountNo,
    required this.accountBalance,
    required this.accountId,
    required this.client,
    required this.clientId,
    required this.savingsProductName,
    required this.bvn,
  });

  factory SenderAccount.fromRawJson(String str) =>
      SenderAccount.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SenderAccount.fromJson(Map<String, dynamic> json) => SenderAccount(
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
