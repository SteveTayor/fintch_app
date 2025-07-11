class AirtimeProviderRequest {
  final String? command;
  final String? version;
  final String? country;
  final String? productType;
  final String? productCategory;

  AirtimeProviderRequest({
    this.command,
    this.version,
    this.country,
    this.productType,
    this.productCategory,
  });

  factory AirtimeProviderRequest.fromJson(Map<String, dynamic> json) =>
      AirtimeProviderRequest(
        command: json["command"],
        version: json["version"],
        country: json["country"],
        productType: json["productType"],
        productCategory: json["productCategory"],
      );

  Map<String, dynamic> toJson() => {
        "command": command,
        "version": version,
        "country": country,
        "productType": productType,
        "productCategory": productCategory,
      };
}
