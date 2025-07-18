class GetAllBillProviderResponse {
  final bool? error;
  final String? message;
  final BillProviderData? data;

  GetAllBillProviderResponse({
    this.error,
    this.message,
    this.data,
  });

  factory GetAllBillProviderResponse.fromJson(Map<String, dynamic> json) =>
      GetAllBillProviderResponse(
        error: json["error"],
        message: json["message"],
        data: json["data"] == null
            ? null
            : BillProviderData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "error": error,
        "message": message,
        "data": data?.toJson(),
      };
}

class BillProviderData {
  final ProviderProductStatus? status;
  final String? command;
  final int? timestamp;
  final int? reference;
  final Result? result;

  BillProviderData({
    this.status,
    this.command,
    this.timestamp,
    this.reference,
    this.result,
  });

  factory BillProviderData.fromJson(Map<String, dynamic> json) =>
      BillProviderData(
        status: json["status"] == null
            ? null
            : ProviderProductStatus.fromJson(json["status"]),
        command: json["command"],
        timestamp: json["timestamp"],
        reference: json["reference"],
        result: json["result"] == null ? null : Result.fromJson(json["result"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status?.toJson(),
        "command": command,
        "timestamp": timestamp,
        "reference": reference,
        "result": result?.toJson(),
      };
}

class Result {
  final ProviderProductType? type;
  final List<String>? productTypes;
  final Map<String, ProviderProduct>? products;
  final Currency? currency;

  Result({
    this.type,
    this.productTypes,
    this.products,
    this.currency,
  });

  factory Result.fromJson(Map<String, dynamic> json) => Result(
        type: json["type"] == null
            ? null
            : ProviderProductType.fromJson(json["type"]),
        productTypes: json["productTypes"] == null
            ? []
            : List<String>.from(json["productTypes"]!.map((x) => x)),
        products: Map.from(json["products"]!).map(
          (k, v) =>
              MapEntry<String, ProviderProduct>(k, ProviderProduct.fromJson(v)),
        ),
        currency: json["currency"] == null
            ? null
            : Currency.fromJson(json["currency"]),
      );

  Map<String, dynamic> toJson() => {
        "type": type?.toJson(),
        "productTypes": productTypes == null
            ? []
            : List<dynamic>.from(productTypes!.map((x) => x)),
        "products": Map.from(products!)
            .map((k, v) => MapEntry<String, dynamic>(k, v.toJson())),
        "currency": currency?.toJson(),
      };
}

class Currency {
  final String? currencyOperator;
  final String? user;

  Currency({
    this.currencyOperator,
    this.user,
  });

  factory Currency.fromJson(Map<String, dynamic> json) => Currency(
        currencyOperator: json["operator"],
        user: json["user"],
      );

  Map<String, dynamic> toJson() => {
        "operator": currencyOperator,
        "user": user,
      };
}

class ProviderProduct {
  final String? id;
  final ProviderProductType? productType;
  final ProviderProductType? productCategory;
  final String? priceType;
  final String? name;
  final ProviderProductPrice? price;

  ProviderProduct({
    this.id,
    this.productType,
    this.productCategory,
    this.priceType,
    this.name,
    this.price,
  });

  factory ProviderProduct.fromJson(Map<String, dynamic> json) =>
      ProviderProduct(
        id: json["id"],
        productType: json["productType"] == null
            ? null
            : ProviderProductType.fromJson(json["productType"]),
        productCategory: json["productCategory"] == null
            ? null
            : ProviderProductType.fromJson(json["productCategory"]),
        priceType: json["priceType"],
        name: json["name"],
        price: json["price"] == null
            ? null
            : ProviderProductPrice.fromJson(json["price"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "productType": productType?.toJson(),
        "productCategory": productCategory?.toJson(),
        "priceType": priceType,
        "name": name,
        "price": price?.toJson(),
      };
}

class ProviderProductPrice {
  final Currency? min;
  final Currency? max;
  final String? priceOperator;
  final String? user;

  ProviderProductPrice({
    this.min,
    this.max,
    this.priceOperator,
    this.user,
  });

  factory ProviderProductPrice.fromJson(Map<String, dynamic> json) =>
      ProviderProductPrice(
        min: json["min"] == null ? null : Currency.fromJson(json["min"]),
        max: json["max"] == null ? null : Currency.fromJson(json["max"]),
        priceOperator: json["operator"],
        user: json["user"],
      );

  Map<String, dynamic> toJson() => {
        "min": min?.toJson(),
        "max": max?.toJson(),
        "operator": priceOperator,
        "user": user,
      };
}

class ProviderProductType {
  final String? id;
  final String? name;

  ProviderProductType({
    this.id,
    this.name,
  });

  factory ProviderProductType.fromJson(Map<String, dynamic> json) =>
      ProviderProductType(
        id: json["id"],
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
      };
}

class ProviderProductStatus {
  final int? id;
  final String? name;
  final int? type;
  final String? typeName;

  ProviderProductStatus({
    this.id,
    this.name,
    this.type,
    this.typeName,
  });

  factory ProviderProductStatus.fromJson(Map<String, dynamic> json) =>
      ProviderProductStatus(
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
