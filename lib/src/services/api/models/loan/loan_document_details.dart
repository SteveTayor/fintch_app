import "dart:convert";

class LoanDocumentDetails {
  final String? validIdentificationType;
  final String? validIdentification;
  final String? utilityBill;
  final String? signature;
  final String? passport;
  final String? bankStatement;
  final String? seal;
  final String? cacCertificate;
  final String? othersName;
  final String? others;
  final String? personalPhoto;
  final String? identityCard;

  LoanDocumentDetails({
    required this.validIdentificationType,
    required this.validIdentification,
    required this.utilityBill,
    required this.signature,
    required this.passport,
    required this.bankStatement,
    required this.seal,
    required this.cacCertificate,
    required this.othersName,
    required this.others,
    required this.personalPhoto,
    required this.identityCard,
  });

  factory LoanDocumentDetails.fromRawJson(String str) =>
      LoanDocumentDetails.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory LoanDocumentDetails.fromJson(Map<String, dynamic> json) =>
      LoanDocumentDetails(
        validIdentificationType: json["validIdentificationType"],
        validIdentification: json["validIdentification"],
        utilityBill: json["utilityBill"],
        signature: json["signature"],
        passport: json["passport"],
        bankStatement: json["bankStatement"],
        seal: json["seal"],
        cacCertificate: json["cacCertificate"],
        othersName: json["othersName"],
        others: json["others"],
        personalPhoto: json["personalPhoto"],
        identityCard: json["identityCard"],
      );

  Map<String, dynamic> toJson() => {
        "validIdentificationType": validIdentificationType,
        "validIdentification": validIdentification,
        "utilityBill": utilityBill,
        "signature": signature,
        "passport": passport,
        "bankStatement": bankStatement,
        "seal": seal,
        "cacCertificate": cacCertificate,
        "othersName": othersName,
        "others": others,
        "personalPhoto": personalPhoto,
        "identityCard": identityCard,
      };
}
