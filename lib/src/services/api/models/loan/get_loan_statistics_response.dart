import "dart:convert";

class GetLoanStatisticsResponse {
  final num? totalLoanAmount;
  final num? totalPaidLoanAmount;
  final num? totalApprovedLoanAmount;
  final num? totalPendingLoanAmount;

  GetLoanStatisticsResponse({
    required this.totalLoanAmount,
    required this.totalPaidLoanAmount,
    required this.totalApprovedLoanAmount,
    required this.totalPendingLoanAmount,
  });

  factory GetLoanStatisticsResponse.fromRawJson(String str) =>
      GetLoanStatisticsResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory GetLoanStatisticsResponse.fromJson(Map<String, dynamic> json) =>
      GetLoanStatisticsResponse(
        totalLoanAmount: json["totalLoanAmount"],
        totalPaidLoanAmount: json["totalPaidLoanAmount"],
        totalApprovedLoanAmount: json["totalApprovedLoanAmount"],
        totalPendingLoanAmount: json["totalPendingLoanAmount"],
      );

  Map<String, dynamic> toJson() => {
        "totalLoanAmount": totalLoanAmount,
        "totalPaidLoanAmount": totalPaidLoanAmount,
        "totalApprovedLoanAmount": totalApprovedLoanAmount,
        "totalPendingLoanAmount": totalPendingLoanAmount,
      };
}
