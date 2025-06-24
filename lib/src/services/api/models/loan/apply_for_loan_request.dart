import "dart:convert";

class ApplyForLoanRequest {
  final double amount;
  final String email;
  final String loanTenor;
  final String loanType;
  final String note;
  final String reason;

  ApplyForLoanRequest({
    required this.amount,
    required this.email,
    required this.loanTenor,
    required this.loanType,
    required this.note,
    required this.reason,
  });

  factory ApplyForLoanRequest.fromRawJson(String str) =>
      ApplyForLoanRequest.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ApplyForLoanRequest.fromJson(Map<String, dynamic> json) =>
      ApplyForLoanRequest(
        amount: json["amount"],
        email: json["email"],
        loanTenor: json["loanTenor"],
        loanType: json["loanType"],
        note: json["note"],
        reason: json["reason"],
      );

  Map<String, dynamic> toJson() => {
        "amount": amount,
        "email": email,
        "loanTenor": loanTenor,
        "loanType": loanType,
        "note": note,
        "reason": reason,
      };
}
