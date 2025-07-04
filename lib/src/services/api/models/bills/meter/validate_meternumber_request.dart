class ValidateMeterNumberRequest {
  final String? version;
  final String? command;
  final String? accountId;
  final int? productId;

  ValidateMeterNumberRequest({
    this.version,
    this.command,
    this.accountId,
    this.productId,
  });

  factory ValidateMeterNumberRequest.fromJson(Map<String, dynamic> json) =>
      ValidateMeterNumberRequest(
        version: json["version"],
        command: json["command"],
        accountId: json["accountId"],
        productId: json["productId"],
      );

  Map<String, dynamic> toJson() => {
        "version": version,
        "command": command,
        "accountId": accountId,
        "productId": productId,
      };
}
