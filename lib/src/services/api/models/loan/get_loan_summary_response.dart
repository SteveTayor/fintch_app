import "dart:convert";

class GetLoanSummaryResponse {
  final String amount;
  final String tenor;
  final int numberOfRepayments;
  final String monthlyInterestRate;
  final String totalInterestRate;
  final List<DateTime> paybackSchedule;
  final DateTime finalPaybackDate;
  final num monthlyPaybackAmount;
  final num totalPaybackAmount;
  final String linkToLoanTerms;

  GetLoanSummaryResponse({
    required this.amount,
    required this.tenor,
    required this.numberOfRepayments,
    required this.monthlyInterestRate,
    required this.totalInterestRate,
    required this.paybackSchedule,
    required this.finalPaybackDate,
    required this.monthlyPaybackAmount,
    required this.totalPaybackAmount,
    required this.linkToLoanTerms,
  });

  factory GetLoanSummaryResponse.fromRawJson(String str) =>
      GetLoanSummaryResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory GetLoanSummaryResponse.fromJson(Map<String, dynamic> json) =>
      GetLoanSummaryResponse(
        amount: json["Amount"],
        tenor: json["Tenor"],
        numberOfRepayments: json["Number Of Repayments"],
        monthlyInterestRate: json["Monthly Interest Rate"],
        totalInterestRate: json["Total Interest Rate"],
        paybackSchedule: List<DateTime>.from(
          json["Payback Schedule"].map((x) => DateTime.parse(x)),
        ),
        finalPaybackDate: DateTime.parse(json["Final Payback Date"]),
        monthlyPaybackAmount: json["Monthly Payback Amount"],
        totalPaybackAmount: json["Total Payback Amount"],
        linkToLoanTerms: json["LinkToLoanTerms"],
      );

  Map<String, dynamic> toJson() => {
        "Amount": amount,
        "Tenor": tenor,
        "Number Of Repayments": numberOfRepayments,
        "Monthly Interest Rate": monthlyInterestRate,
        "Total Interest Rate": totalInterestRate,
        "Payback Schedule":
            List<dynamic>.from(paybackSchedule.map((x) => x.toIso8601String())),
        "Final Payback Date": finalPaybackDate.toIso8601String(),
        "Monthly Payback Amount": monthlyPaybackAmount,
        "Total Payback Amount": totalPaybackAmount,
        "LinkToLoanTerms": linkToLoanTerms,
      };
}
