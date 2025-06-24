import "dart:convert";

class ArmUserBankDetails {
  final String bankName;
  final String bankAccountNumber;
  final String bankCode;
  final String branchCode;

  ArmUserBankDetails({
    required this.bankName,
    required this.bankAccountNumber,
    required this.bankCode,
    required this.branchCode,
  });

  factory ArmUserBankDetails.fromRawJson(String str) =>
      ArmUserBankDetails.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ArmUserBankDetails.fromJson(Map<String, dynamic> json) =>
      ArmUserBankDetails(
        bankName: json["bankName"],
        bankAccountNumber: json["bankAccountNumber"],
        bankCode: json["bankCode"],
        branchCode: json["branchCode"],
      );

  Map<String, dynamic> toJson() => {
        "bankName": bankName,
        "bankAccountNumber": bankAccountNumber,
        "bankCode": bankCode,
        "branchCode": branchCode,
      };
}
