import 'dart:convert';

GetOtpLendaInvestmentRequest getOtpLendaInvestmentRequestFromJson(String str) =>
    GetOtpLendaInvestmentRequest.fromJson(json.decode(str));

String getOtpLendaInvestmentRequestToJson(GetOtpLendaInvestmentRequest data) =>
    json.encode(data.toJson());

class GetOtpLendaInvestmentRequest {
  final String? investmentId;
  // final String? amount;

  GetOtpLendaInvestmentRequest({
    required this.investmentId,
    // required this.amount,
  });
  factory GetOtpLendaInvestmentRequest.fromJson(Map<String, dynamic> json) =>
      GetOtpLendaInvestmentRequest(
        investmentId: json["id"].toString(),
        // amount: json["amount"] is String
        //     ? num.parse(json["amount"])
        //     : json["amount"],
      );

  Map<String, dynamic> toJson() => {
        "id": investmentId,
        // "amount": amount,
      };
}
