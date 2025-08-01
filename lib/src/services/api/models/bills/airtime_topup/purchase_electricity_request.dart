class PurchaseElectricityRequest {
  final String? serviceType;
  final String? billType;
  final String? command;
  final num? operator;
  final String? msisdn;
  final String? amountOperator;
  final String? accountId;
  final String? productId;
  final String? fromWalletIdAccountNumber;
  final String? transactionPin;
  final String? version;

  PurchaseElectricityRequest({
    this.serviceType,
    this.billType,
    this.command,
    this.operator,
    this.msisdn,
    this.amountOperator,
    this.accountId,
    this.productId,
    this.fromWalletIdAccountNumber,
    this.transactionPin,
    this.version,
  });

  factory PurchaseElectricityRequest.fromJson(Map<String, dynamic> json) =>
      PurchaseElectricityRequest(
        serviceType: json["serviceType"],
        billType: json["billType"],
        command: json["command"],
        operator: json["operator"],
        msisdn: json["msisdn"],
        amountOperator: json["amountOperator"],
        accountId: json["accountId"],
        productId: json["productId"],
        fromWalletIdAccountNumber: json["fromWalletIdAccountNumber"],
        transactionPin: json["transactionPin"],
        version: json["version"],
      );

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{
      "serviceType": serviceType,
      "billType": billType,
      "command": command,
      "operator": operator,
      "msisdn": msisdn,
      "amountOperator": amountOperator,
      "accountId": accountId,
      "productId": productId,
      "fromWalletIdAccountNumber": fromWalletIdAccountNumber,
      "transactionPin": transactionPin,
      "version": version,
    };

    // Clean out any null values to mimic working web payload
    map.removeWhere((key, value) => value == null);
    return map;
  }
}
