class PurchaseAnyProviderRequest {
  // final Auth? auth;
  final String? serviceType;
  final String? billType;
  final String? bouquetTypes;
  final String? command;
  final num? purchaseAnyProviderRequestOperator;
  final String? msisdn;

  final String? amountOperator;
  final String? accountId;
  final String? dataType;
  final dynamic productId;
  final String? operator;
  final int? simulate;
  final String? fromWalletIdAccountNumber;
  final String? transactionPin;
  final String? version;
  final String? amount;
  final String? id;

  PurchaseAnyProviderRequest({
    // this.auth,
    this.serviceType,
    this.billType,
    this.bouquetTypes,
    this.command,
    this.operator,
    this.purchaseAnyProviderRequestOperator,
    this.msisdn,
    this.dataType,
    this.amountOperator,
    this.accountId,
    this.productId,
    this.simulate,
    this.fromWalletIdAccountNumber,
    this.transactionPin,
    this.version,
    this.amount,
    this.id,
  });

  factory PurchaseAnyProviderRequest.fromJson(Map<String, dynamic> json) =>
      PurchaseAnyProviderRequest(
        // auth: json["auth"] == null ? null : Auth.fromJson(json["auth"]),
        serviceType: json["serviceType"] ?? "",
        billType: json["billType"] ?? "",
        bouquetTypes: json["bouquetTypes"] ?? "",
        dataType: json["DataTypes"] ?? "",
        command: json["command"] ?? "",
        purchaseAnyProviderRequestOperator: json["operator"],
        msisdn: json["msisdn"],
        amountOperator: json["amountOperator"],
        accountId: json["accountId"] ?? "",
        amount: json["amount"],
        productId: json["productId"],
        simulate: json["simulate"] ?? 0,
        fromWalletIdAccountNumber: json["fromWalletIdAccountNumber"],
        transactionPin: json["transactionPin"],
        version: json["version"],
        id: json["id"] ?? "",
      );

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{
      "serviceType": serviceType,
      "billType": billType,
      "bouquetTypes": bouquetTypes,
      "command": command,
      "DataTypes": dataType,
      "operator": purchaseAnyProviderRequestOperator ?? operator,
      "msisdn": msisdn,
      "amountOperator": amountOperator,
      "accountId": accountId,
      "productId": productId,
      "simulate": simulate,
      "fromWalletIdAccountNumber": fromWalletIdAccountNumber,
      "transactionPin": transactionPin,
      "version": version,
      "amount": amount,
      "id": id,
    };

    // Remove all null entries
    map.removeWhere((key, value) => value == null);

    return map;
  }
}

// class Auth {
//   final String? username;
//   final String? salt;
//   final String? password;
//   final String? signature;

//   Auth({
//     this.username,
//     this.salt,
//     this.password,
//     this.signature,
//   });

//   factory Auth.fromJson(Map<String, dynamic> json) => Auth(
//         username: json["username"] ?? "",
//         salt: json["salt"] ?? "",
//         password: json["password"] ?? "",
//         signature: json["signature"] ?? "",
//       );

//   Map<String, dynamic> toJson() => {
//         "username": username,
//         "salt": salt,
//         "password": password,
//         "signature": signature,
//       };
// }
