import "dart:convert";

class GetActiveInvestmentResponse {
  final bool? error;
  final String? message;
  final List<InvestmentsData>? data;

  GetActiveInvestmentResponse({
    this.error,
    this.message,
    this.data,
  });

  factory GetActiveInvestmentResponse.fromRawJson(String str) =>
      GetActiveInvestmentResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory GetActiveInvestmentResponse.fromJson(Map<String, dynamic> json) =>
      GetActiveInvestmentResponse(
        error: json["error"],
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<InvestmentsData>.from(
                json["data"]!.map((x) => InvestmentsData.fromJson(x)),
              ),
      );

  Map<String, dynamic> toJson() => {
        "error": error,
        "message": message,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class InvestmentsData {
  final String? id;
  final String? userId;
  final String? productCode;
  final String? membershipId;
  final String? potentialClientId;
  final String? nipTransactionReference;
  final String? nipTransactionStatus;
  final int? investmentAmount;
  final int? redemptionAmount;
  final String? processStatus;
  final String? redemptionStatus;
  final int? topUpAmount;
  final String? topUpStatus;
  final String? trackingId;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? v;
  final String? leadId;

  InvestmentsData({
    this.id,
    this.userId,
    this.productCode,
    this.membershipId,
    this.potentialClientId,
    this.nipTransactionReference,
    this.nipTransactionStatus,
    this.investmentAmount,
    this.redemptionAmount,
    this.processStatus,
    this.redemptionStatus,
    this.topUpAmount,
    this.topUpStatus,
    this.trackingId,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.leadId,
  });

  factory InvestmentsData.fromRawJson(String str) =>
      InvestmentsData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory InvestmentsData.fromJson(Map<String, dynamic> json) =>
      InvestmentsData(
        id: json["_id"],
        userId: json["userId"],
        productCode: json["productCode"],
        membershipId: json["membershipId"],
        potentialClientId: json["potentialClientId"],
        nipTransactionReference: json["nipTransactionReference"],
        nipTransactionStatus: json["nipTransactionStatus"],
        investmentAmount: json["investmentAmount"],
        redemptionAmount: json["redemptionAmount"],
        processStatus: json["processStatus"],
        redemptionStatus: json["redemptionStatus"],
        topUpAmount: json["topUpAmount"],
        topUpStatus: json["topUpStatus"],
        trackingId: json["trackingId"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        leadId: json["leadId"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "userId": userId,
        "productCode": productCode,
        "membershipId": membershipId,
        "potentialClientId": potentialClientId,
        "nipTransactionReference": nipTransactionReference,
        "nipTransactionStatus": nipTransactionStatus,
        "investmentAmount": investmentAmount,
        "redemptionAmount": redemptionAmount,
        "processStatus": processStatus,
        "redemptionStatus": redemptionStatus,
        "topUpAmount": topUpAmount,
        "topUpStatus": topUpStatus,
        "trackingId": trackingId,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "leadId": leadId,
      };
}
