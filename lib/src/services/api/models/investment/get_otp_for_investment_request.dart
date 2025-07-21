import 'dart:convert';

GetOtpLendaInvestmentRequest getOtpLendaInvestmentRequestFromJson(
        String str) =>
    GetOtpLendaInvestmentRequest.fromJson(json.decode(str));

String getOtpLendaInvestmentRequestToJson(
        GetOtpLendaInvestmentRequest data) =>
    json.encode(data.toJson());

class GetOtpLendaInvestmentRequest {
  final String investmentId;
  final int amount;

  GetOtpLendaInvestmentRequest({
    required this.investmentId,
    required this.amount,
  });

  factory GetOtpLendaInvestmentRequest.fromJson(
          Map<String, dynamic> json) =>
      GetOtpLendaInvestmentRequest(
        investmentId: json["investmentId"],
        amount: json["amount"],
      );

  Map<String, dynamic> toJson() => {
        "investmentId": investmentId,
        "amount": amount,
      };
}
