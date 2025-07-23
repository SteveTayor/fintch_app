import 'dart:convert';

TopupLendaInvestmentRequest topupLendaInvestmentRequestFromJson(String str) =>
    TopupLendaInvestmentRequest.fromJson(json.decode(str));

String topupLendaInvestmentRequestToJson(TopupLendaInvestmentRequest data) =>
    json.encode(data.toJson());

class TopupLendaInvestmentRequest {
  final String investmentId;
  final String amount;
  final String transactionPin;

  TopupLendaInvestmentRequest({
    required this.investmentId,
    required this.amount,
    required this.transactionPin,
  });

  factory TopupLendaInvestmentRequest.fromJson(Map<String, dynamic> json) =>
      TopupLendaInvestmentRequest(
        investmentId: json["investmentId"],
        amount: json["amount"],
        transactionPin: json["transactionPin"],
      );

  Map<String, dynamic> toJson() => {
        "investmentId": investmentId,
        "amount": amount,
        "transactionPin": transactionPin,
      };
}
