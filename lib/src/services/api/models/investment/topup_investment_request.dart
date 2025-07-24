import 'dart:convert';

TopupLendaInvestmentRequest topupLendaInvestmentRequestFromJson(String str) =>
    TopupLendaInvestmentRequest.fromJson(json.decode(str));

String topupLendaInvestmentRequestToJson(TopupLendaInvestmentRequest data) =>
    json.encode(data.toJson());

class TopupLendaInvestmentRequest {
  final String id;
  final String topUpAmount;
  final String transactionPin;
  final String? fromWalletIdAccountNumber; // Optional field

  TopupLendaInvestmentRequest({
    required this.id,
    required this.topUpAmount,
    required this.transactionPin,
    this.fromWalletIdAccountNumber,
  });

  factory TopupLendaInvestmentRequest.fromJson(Map<String, dynamic> json) =>
      TopupLendaInvestmentRequest(
        id: json["id"],
        topUpAmount: json["topUpAmount"],
        transactionPin: json["transactionPin"],
        fromWalletIdAccountNumber: json["fromWalletIdAccountNumber"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "topUpAmount": topUpAmount,
        "transactionPin": transactionPin,
        if (fromWalletIdAccountNumber != null)
          "fromWalletIdAccountNumber": fromWalletIdAccountNumber,
      };
}
