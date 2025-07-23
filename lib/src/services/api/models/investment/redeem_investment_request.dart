import 'dart:convert';

RedeemLendaInvestmentRequest redeemLendaInvestmentRequestFromJson(String str) =>
    RedeemLendaInvestmentRequest.fromJson(json.decode(str));

String redeemLendaInvestmentRequestToJson(RedeemLendaInvestmentRequest data) =>
    json.encode(data.toJson());

class RedeemLendaInvestmentRequest {
  final String investmentId;
  final String otp;
  final String amount;
  final String transactionPin;

  RedeemLendaInvestmentRequest({
    required this.investmentId,
    required this.otp,
    required this.amount,
    required this.transactionPin,
  });

  factory RedeemLendaInvestmentRequest.fromJson(Map<String, dynamic> json) =>
      RedeemLendaInvestmentRequest(
        investmentId: json["investmentId"],
        otp: json["otp"],
        amount: json["amount"].toString(),
        transactionPin: json["transactionPin"],
      );

  Map<String, dynamic> toJson() => {
        "investmentId": investmentId,
        "otp": otp,
        "amount": amount,
        "transactionPin": transactionPin,
      };
}
