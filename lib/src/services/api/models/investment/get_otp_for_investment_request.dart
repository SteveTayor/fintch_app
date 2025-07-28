import 'dart:convert';

GetOtpLendaInvestmentRequest getOtpLendaInvestmentRequestFromJson(String str) =>
    GetOtpLendaInvestmentRequest.fromJson(json.decode(str));

String getOtpLendaInvestmentRequestToJson(GetOtpLendaInvestmentRequest data) =>
    json.encode(data.toJson());

class GetOtpLendaInvestmentRequest {
  final String? investmentId;

  GetOtpLendaInvestmentRequest({
    required this.investmentId,
  });

  factory GetOtpLendaInvestmentRequest.fromJson(Map<String, dynamic> json) =>
      GetOtpLendaInvestmentRequest(
        investmentId: json["id"].toString(),
      );

  Map<String, dynamic> toJson() => {
        "id": investmentId,
      };
}
