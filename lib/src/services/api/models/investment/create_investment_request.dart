class CreateLendaInvestmentRequest {
  final String investmentType;
  final String investmentTenor;
  final String investmentAmount;
  final String transactionPin;
  final String fromWalletIdAccountNumber;

  CreateLendaInvestmentRequest({
    required this.investmentType,
    required this.investmentTenor,
    required this.investmentAmount,
    required this.transactionPin,
    required this.fromWalletIdAccountNumber,
  });

  factory CreateLendaInvestmentRequest.fromJson(Map<String, dynamic> json) =>
      CreateLendaInvestmentRequest(
        investmentType: json["investmentType"],
        investmentTenor: json["investmentTenor"],
        investmentAmount: json["investmentAmount"],
        transactionPin: json["transactionPin"],
        fromWalletIdAccountNumber: json["fromWalletIdAccountNumber"],
      );

  Map<String, dynamic> toJson() => {
        "investmentType": investmentType,
        "investmentTenor": investmentTenor,
        "investmentAmount": investmentAmount,
        "transactionPin": transactionPin,
        "fromWalletIdAccountNumber": fromWalletIdAccountNumber,
      };
}
