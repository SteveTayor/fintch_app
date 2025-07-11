class ProviderProductRequest {
  final String? version;
  final String? command;
  final num? providerProductRequestOperator;
  final String? productCategory;

  ProviderProductRequest({
    this.version,
    this.command,
    this.providerProductRequestOperator,
    this.productCategory,
  });

  factory ProviderProductRequest.fromJson(Map<String, dynamic> json) =>
      ProviderProductRequest(
        version: json["version"],
        command: json["command"],
        providerProductRequestOperator: json["operator"],
        productCategory: json["productCategory"],
      );

  Map<String, dynamic> toJson() => {
        "version": version,
        "command": command,
        "operator": providerProductRequestOperator,
        "productCategory": productCategory,
      };
}
