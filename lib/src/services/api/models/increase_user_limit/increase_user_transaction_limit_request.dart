import "dart:convert";

class IncreaseUserTransactionLimitRequest {
  final int transactionLimit;
  final int dailyTransactionLimit;

  IncreaseUserTransactionLimitRequest({
    required this.transactionLimit,
    required this.dailyTransactionLimit,
  });

  factory IncreaseUserTransactionLimitRequest.fromRawJson(String str) =>
      IncreaseUserTransactionLimitRequest.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory IncreaseUserTransactionLimitRequest.fromJson(
    Map<String, dynamic> json,
  ) =>
      IncreaseUserTransactionLimitRequest(
        transactionLimit: json["transactionLimit"],
        dailyTransactionLimit: json["dailyTransactionLimit"],
      );

  Map<String, dynamic> toJson() => {
        "transactionLimit": transactionLimit,
        "dailyTransactionLimit": dailyTransactionLimit,
      };
}
