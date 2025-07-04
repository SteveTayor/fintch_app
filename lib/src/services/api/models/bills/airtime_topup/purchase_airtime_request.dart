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
  final int? productId;
  final int? simulate;
  final String? fromWalletIdAccountNumber;
  final String? transactionPin;
  final String? version;
  final String? amount;

  PurchaseAnyProviderRequest({
    // this.auth,
    this.serviceType,
    this.billType,
    this.bouquetTypes,
    this.command,
    this.purchaseAnyProviderRequestOperator,
    this.msisdn,
    this.amountOperator,
    this.accountId,
    this.productId,
    this.simulate,
    this.fromWalletIdAccountNumber,
    this.transactionPin,
    this.version,
    this.amount,
  });

  factory PurchaseAnyProviderRequest.fromJson(Map<String, dynamic> json) =>
      PurchaseAnyProviderRequest(
        // auth: json["auth"] == null ? null : Auth.fromJson(json["auth"]),
        serviceType: json["serviceType"],
        billType: json["billType"],
        bouquetTypes: json["bouquetTypes"],
        command: json["command"],
        purchaseAnyProviderRequestOperator: json["operator"],
        msisdn: json["msisdn"],
        amountOperator: json["amountOperator"],
        accountId: json["accountId"],
        amount: json["amount"],
        productId: json["productId"],
        simulate: json["simulate"],
        fromWalletIdAccountNumber: json["fromWalletIdAccountNumber"],
        transactionPin: json["transactionPin"],
        version: json["version"],
      );

  Map<String, dynamic> toJson() => {
        // "auth": auth?.toJson(),
        "serviceType": serviceType,
        "billType": billType,
        "bouquetTypes": bouquetTypes,
        "command": command,
        "amount": amount,
        "operator": purchaseAnyProviderRequestOperator,
        "msisdn": msisdn,
        "amountOperator": amountOperator,
        "accountId": accountId,
        "productId": productId,
        "simulate": simulate,
        "fromWalletIdAccountNumber": fromWalletIdAccountNumber,
        "transactionPin": transactionPin,
        "version": version,
      };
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
