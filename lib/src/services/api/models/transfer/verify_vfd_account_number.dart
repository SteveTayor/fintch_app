import "dart:convert";

class VerifyVfdAccountNumberResponse {
  final String? status;
  final String message;
  final Data? data;

  VerifyVfdAccountNumberResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory VerifyVfdAccountNumberResponse.fromRawJson(String str) =>
      VerifyVfdAccountNumberResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory VerifyVfdAccountNumberResponse.fromJson(Map<String, dynamic> json) =>
      VerifyVfdAccountNumberResponse(
        status: json["status"],
        message: json["message"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "data": data?.toJson(),
      };
}

class Data {
  final String accountNo;
  final String accountBalance;
  final String accountId;
  final String client;
  final String clientId;
  final String savingsProductName;
  final String bvn;

  Data({
    required this.accountNo,
    required this.accountBalance,
    required this.accountId,
    required this.client,
    required this.clientId,
    required this.savingsProductName,
    required this.bvn,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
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
