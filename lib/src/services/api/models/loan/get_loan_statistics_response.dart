import "dart:convert";

class GetLoanStatisticsResponse {
  final int totalLoanAmount;
  final int totalPaidLoanAmount;
  final int totalApprovedLoanAmount;

  GetLoanStatisticsResponse({
    required this.totalLoanAmount,
    required this.totalPaidLoanAmount,
    required this.totalApprovedLoanAmount,
  });

  factory GetLoanStatisticsResponse.fromRawJson(String str) =>
      GetLoanStatisticsResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory GetLoanStatisticsResponse.fromJson(Map<String, dynamic> json) =>
      GetLoanStatisticsResponse(
        totalLoanAmount: json["totalLoanAmount"],
        totalPaidLoanAmount: json["totalPaidLoanAmount"],
        totalApprovedLoanAmount: json["totalApprovedLoanAmount"],
      );

  Map<String, dynamic> toJson() => {
        "totalLoanAmount": totalLoanAmount,
        "totalPaidLoanAmount": totalPaidLoanAmount,
        "totalApprovedLoanAmount": totalApprovedLoanAmount,
      };
}
