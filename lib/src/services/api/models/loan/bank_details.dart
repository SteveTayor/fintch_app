import "dart:convert";

class BankDetails {
  final String email;
  final String bankName;
  final String bankAccountName;
  final String bankAccountNumber;
  final bool hasOnlineBanking;
  final bool wasLoanTakenWithinTheLast12Months;
  final String? loanAmount;

  BankDetails({
    required this.email,
    required this.bankName,
    required this.bankAccountName,
    required this.bankAccountNumber,
    required this.hasOnlineBanking,
    required this.wasLoanTakenWithinTheLast12Months,
    required this.loanAmount,
  });

  factory BankDetails.fromRawJson(String str) =>
      BankDetails.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory BankDetails.fromJson(Map<String, dynamic> json) => BankDetails(
        email: json["email"],
        bankName: json["bankName"],
        bankAccountName: json["bankAccountName"],
        bankAccountNumber: json["bankAccountNumber"],
        hasOnlineBanking: json["hasOnlineBanking"],
        wasLoanTakenWithinTheLast12Months:
            json["wasLoanTakenWithinTheLast12Months"],
        loanAmount: json["loanAmount"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "email": email,
        "bankName": bankName,
        "bankAccountName": bankAccountName,
        "bankAccountNumber": bankAccountNumber,
        "hasOnlineBanking": hasOnlineBanking,
        "wasLoanTakenWithinTheLast12Months": wasLoanTakenWithinTheLast12Months,
        "loanAmount": loanAmount,
      };
}
