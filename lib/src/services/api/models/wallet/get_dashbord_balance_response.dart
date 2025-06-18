import "dart:convert";

class GetDashboardBalancesResponse {
  final bool error;
  final String message;
  final DashboardBalances data;

  GetDashboardBalancesResponse({
    required this.error,
    required this.message,
    required this.data,
  });

  factory GetDashboardBalancesResponse.fromRawJson(String str) =>
      GetDashboardBalancesResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory GetDashboardBalancesResponse.fromJson(Map<String, dynamic> json) =>
      GetDashboardBalancesResponse(
        error: json["error"],
        message: json["message"],
        data: DashboardBalances.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "error": error,
        "message": message,
        "data": data.toJson(),
      };
}

class DashboardBalances {
  final String loanBalance;
  final String investmentBalance;

  DashboardBalances({
    required this.loanBalance,
    required this.investmentBalance,
  });

  factory DashboardBalances.fromRawJson(String str) =>
      DashboardBalances.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DashboardBalances.fromJson(Map<String, dynamic> json) =>
      DashboardBalances(
        loanBalance: json["loanBalance"],
        investmentBalance: json["investmentBalance"],
      );

  Map<String, dynamic> toJson() => {
        "loanBalance": loanBalance,
        "investmentBalance": investmentBalance,
      };
}
