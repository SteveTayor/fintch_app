import "dart:convert";

class GetLoanBalanceResponse {
  final bool error;
  final String message;
  final LoanBalanceData? loanBalanceData;

  GetLoanBalanceResponse({
    required this.error,
    required this.message,
    required this.loanBalanceData,
  });

  factory GetLoanBalanceResponse.fromRawJson(String str) =>
      GetLoanBalanceResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory GetLoanBalanceResponse.fromJson(Map<String, dynamic> json) =>
      GetLoanBalanceResponse(
        error: json["error"],
        message: json["message"],
        loanBalanceData: json["data"] == null
            ? null
            : LoanBalanceData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "error": error,
        "message": message,
        "data": loanBalanceData?.toJson(),
      };
}

class LoanBalanceData {
  final String loanBalance;
  final String investmentBalance;

  LoanBalanceData({
    required this.loanBalance,
    required this.investmentBalance,
  });

  factory LoanBalanceData.fromRawJson(String str) =>
      LoanBalanceData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory LoanBalanceData.fromJson(Map<String, dynamic> json) =>
      LoanBalanceData(
        loanBalance: json["loanBalance"],
        investmentBalance: json["investmentBalance"],
      );

  Map<String, dynamic> toJson() => {
        "loanBalance": loanBalance,
        "investmentBalance": investmentBalance,
      };
}
