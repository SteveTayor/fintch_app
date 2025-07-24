import 'dart:convert';

RedeemLendaInvestmentRequest redeemLendaInvestmentRequestFromJson(String str) =>
    RedeemLendaInvestmentRequest.fromJson(json.decode(str));

String redeemLendaInvestmentRequestToJson(RedeemLendaInvestmentRequest data) =>
    json.encode(data.toJson());

class RedeemLendaInvestmentRequest {
  final String investmentId;
  final String otp;

  RedeemLendaInvestmentRequest({
    required this.investmentId,
    required this.otp,
  });

  factory RedeemLendaInvestmentRequest.fromJson(Map<String, dynamic> json) =>
      RedeemLendaInvestmentRequest(
        investmentId: json["id"], // Match backend 'id' field
        otp: json["otp"],
      );

  Map<String, dynamic> toJson() => {
        "id": investmentId, // Use 'id' to match backend DTO
        "otp": otp,
      };
}
