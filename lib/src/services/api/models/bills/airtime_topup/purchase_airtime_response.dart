class PurchaseAnyProviderResponse {
  final bool? error;
  final String? message;
  final PurchaseAirtimeData? data;

  PurchaseAnyProviderResponse({
    this.error,
    this.message,
    this.data,
  });

  factory PurchaseAnyProviderResponse.fromJson(Map<String, dynamic> json) =>
      PurchaseAnyProviderResponse(
        error: json["error"],
        message: json["message"],
        data: json["data"] == null
            ? null
            : PurchaseAirtimeData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "error": error,
        "message": message,
        "data": data?.toJson(),
      };
}

class PurchaseAirtimeData {
  final Status? status;
  final String? command;
  final int? timestamp;
  final int? reference;
  final PurchaseAirtimeDataResult? result;

  PurchaseAirtimeData({
    this.status,
    this.command,
    this.timestamp,
    this.reference,
    this.result,
  });

  factory PurchaseAirtimeData.fromJson(Map<String, dynamic> json) =>
      PurchaseAirtimeData(
        status: json["status"] == null ? null : Status.fromJson(json["status"]),
        command: json["command"],
        timestamp: json["timestamp"],
        reference: json["reference"],
        result: json["result"] == null
            ? null
            : PurchaseAirtimeDataResult.fromJson(json["result"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status?.toJson(),
        "command": command,
        "timestamp": timestamp,
        "reference": reference,
        "result": result?.toJson(),
      };
}

class PurchaseAirtimeDataResult {
  final String? id;
  final Operator? resultOperator;
  final Country? country;
  final PurchaseAirtimeAmount? amount;
  final PurchaseAirtimeAmount? currency;
  final String? productId;
  final String? productType;
  final bool? simulation;
  final dynamic userReference;
  final String? msisdn;
  final Balance? balance;

  PurchaseAirtimeDataResult({
    this.id,
    this.resultOperator,
    this.country,
    this.amount,
    this.currency,
    this.productId,
    this.productType,
    this.simulation,
    this.userReference,
    this.msisdn,
    this.balance,
  });

  factory PurchaseAirtimeDataResult.fromJson(Map<String, dynamic> json) =>
      PurchaseAirtimeDataResult(
        id: json["id"],
        resultOperator: json["operator"] == null
            ? null
            : Operator.fromJson(json["operator"]),
        country:
            json["country"] == null ? null : Country.fromJson(json["country"]),
        amount: json["amount"] == null
            ? null
            : PurchaseAirtimeAmount.fromJson(json["amount"]),
        currency: json["currency"] == null
            ? null
            : PurchaseAirtimeAmount.fromJson(json["currency"]),
        productId: json["productId"],
        productType: json["productType"],
        simulation: json["simulation"],
        userReference: json["userReference"],
        msisdn: json["msisdn"],
        balance:
            json["balance"] == null ? null : Balance.fromJson(json["balance"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "operator": resultOperator?.toJson(),
        "country": country?.toJson(),
        "amount": amount?.toJson(),
        "currency": currency?.toJson(),
        "productId": productId,
        "productType": productType,
        "simulation": simulation,
        "userReference": userReference,
        "msisdn": msisdn,
        "balance": balance?.toJson(),
      };
}

class PurchaseAirtimeAmount {
  final String? amountOperator;
  final String? user;

  PurchaseAirtimeAmount({
    this.amountOperator,
    this.user,
  });

  factory PurchaseAirtimeAmount.fromJson(Map<String, dynamic> json) =>
      PurchaseAirtimeAmount(
        amountOperator: json["operator"],
        user: json["user"],
      );

  Map<String, dynamic> toJson() => {
        "operator": amountOperator,
        "user": user,
      };
}

class Balance {
  final String? initial;
  final String? transaction;
  final String? commission;
  final String? commissionPercentage;
  final String? balanceFinal;
  final String? currency;

  Balance({
    this.initial,
    this.transaction,
    this.commission,
    this.commissionPercentage,
    this.balanceFinal,
    this.currency,
  });

  factory Balance.fromJson(Map<String, dynamic> json) => Balance(
        initial: json["initial"],
        transaction: json["transaction"],
        commission: json["commission"],
        commissionPercentage: json["commissionPercentage"],
        balanceFinal: json["final"],
        currency: json["currency"],
      );

  Map<String, dynamic> toJson() => {
        "initial": initial,
        "transaction": transaction,
        "commission": commission,
        "commissionPercentage": commissionPercentage,
        "final": balanceFinal,
        "currency": currency,
      };
}

class Country {
  final String? id;
  final String? name;

  Country({
    this.id,
    this.name,
  });

  factory Country.fromJson(Map<String, dynamic> json) => Country(
        id: json["id"],
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
      };
}

class Operator {
  final String? id;
  final String? name;
  final String? reference;

  Operator({
    this.id,
    this.name,
    this.reference,
  });

  factory Operator.fromJson(Map<String, dynamic> json) => Operator(
        id: json["id"],
        name: json["name"],
        reference: json["reference"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "reference": reference,
      };
}

class Status {
  final int? id;
  final String? name;
  final int? type;
  final String? typeName;

  Status({
    this.id,
    this.name,
    this.type,
    this.typeName,
  });

  factory Status.fromJson(Map<String, dynamic> json) => Status(
        id: json["id"],
        name: json["name"],
        type: json["type"],
        typeName: json["typeName"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "type": type,
        "typeName": typeName,
      };
}
