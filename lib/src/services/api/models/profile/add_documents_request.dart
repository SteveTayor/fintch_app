import "dart:convert";

class AddDocumentsRequest {
  final String validIdentificationType;
  final String validIdentification;
  final String utilityBill;
  final String signature;
  final String passport;
  final String bankStatement;
  final String seal;
  final String cac7;
  final String cac2;
  final String cacCertificate;
  final String lpoFile;
  final String proformaFile;
  final String others;
  final String othersName;
  final String mermat;
  final String personalPhoto;
  final String identityCard;

  AddDocumentsRequest({
    required this.validIdentificationType,
    required this.validIdentification,
    required this.utilityBill,
    required this.signature,
    required this.passport,
    required this.bankStatement,
    required this.seal,
    required this.cac7,
    required this.cac2,
    required this.cacCertificate,
    required this.lpoFile,
    required this.proformaFile,
    required this.others,
    required this.othersName,
    required this.mermat,
    required this.personalPhoto,
    required this.identityCard,
  });

  factory AddDocumentsRequest.fromRawJson(String str) =>
      AddDocumentsRequest.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AddDocumentsRequest.fromJson(Map<String, dynamic> json) =>
      AddDocumentsRequest(
        validIdentificationType: json["validIdentificationType"],
        validIdentification: json["validIdentification"],
        utilityBill: json["utilityBill"],
        signature: json["signature"],
        passport: json["passport"],
        bankStatement: json["bankStatement"],
        seal: json["seal"],
        cac7: json["cac7"],
        cac2: json["cac2"],
        cacCertificate: json["cacCertificate"],
        lpoFile: json["lpoFile"],
        proformaFile: json["proformaFile"],
        others: json["others"],
        othersName: json["othersName"],
        mermat: json["MERMAT"],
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
        "cac7": cac7,
        "cac2": cac2,
        "cacCertificate": cacCertificate,
        "lpoFile": lpoFile,
        "proformaFile": proformaFile,
        "others": others,
        "othersName": othersName,
        "MERMAT": mermat,
        "personalPhoto": personalPhoto,
        "identityCard": identityCard,
      };

  @override
  String toString() {
    return toJson().toString();
  }
}
