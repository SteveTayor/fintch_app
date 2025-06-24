import "dart:convert";

class AddBankDetailsRequest {
  final String bankName;
  final String bankAccountName;
  final String bankAccountNumber;
  final bool wasLoanTakenWithinTheLast12Months;
  final bool hasOnlineBanking;
  final String loanAmount;
  final String email;

  AddBankDetailsRequest({
    required this.bankName,
    required this.bankAccountName,
    required this.bankAccountNumber,
    required this.wasLoanTakenWithinTheLast12Months,
    required this.hasOnlineBanking,
    required this.loanAmount,
    required this.email,
  });

  factory AddBankDetailsRequest.fromRawJson(String str) =>
      AddBankDetailsRequest.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AddBankDetailsRequest.fromJson(Map<String, dynamic> json) =>
      AddBankDetailsRequest(
        bankName: json["bankName"],
        bankAccountName: json["bankAccountName"],
        bankAccountNumber: json["bankAccountNumber"],
        wasLoanTakenWithinTheLast12Months:
            json["wasLoanTakenWithinTheLast12Months"],
        hasOnlineBanking: json["hasOnlineBanking"],
        loanAmount: json["loanAmount"],
        email: json["email"],
      );

  Map<String, dynamic> toJson() => {
        "bankName": bankName,
        "bankAccountName": bankAccountName,
        "bankAccountNumber": bankAccountNumber,
        "wasLoanTakenWithinTheLast12Months": wasLoanTakenWithinTheLast12Months,
        "hasOnlineBanking": hasOnlineBanking,
        "loanAmount": loanAmount,
        "email": email,
      };
}
