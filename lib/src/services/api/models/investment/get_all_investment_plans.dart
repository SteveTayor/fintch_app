import "dart:convert";

class GetAllLendaInvestmentsPlanResponse {
  final String? investmentName;
  final AmountRange? amountRange;
  final double? interestRate;
  final String? description;

  GetAllLendaInvestmentsPlanResponse({
    this.investmentName,
    this.amountRange,
    this.interestRate,
    this.description,
  });

  factory GetAllLendaInvestmentsPlanResponse.fromRawJson(String str) =>
      GetAllLendaInvestmentsPlanResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory GetAllLendaInvestmentsPlanResponse.fromJson(
          Map<String, dynamic> json) =>
      GetAllLendaInvestmentsPlanResponse(
        investmentName: json["investmentName"],
        amountRange: json["amountRange"] == null
            ? null
            : AmountRange.fromJson(json["amountRange"]),
        interestRate: json["interestRate"]?.toDouble(),
        description: json["description"],
      );

  Map<String, dynamic> toJson() => {
        "investmentName": investmentName,
        "amountRange": amountRange?.toJson(),
        "interestRate": interestRate,
        "description": description,
      };
}

class AmountRange {
  final int? minAmount;
  final int? maxAmount;

  AmountRange({
    this.minAmount,
    this.maxAmount,
  });

  factory AmountRange.fromRawJson(String str) =>
      AmountRange.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AmountRange.fromJson(Map<String, dynamic> json) => AmountRange(
        minAmount: json["minAmount"],
        maxAmount: json["maxAmount"],
      );

  Map<String, dynamic> toJson() => {
        "minAmount": minAmount,
        "maxAmount": maxAmount,
      };
}
