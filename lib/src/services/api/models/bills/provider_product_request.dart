class ProviderProductRequest {
  final String? command;
  final String? country;
  final String? version;
  final String? productType;
  final String? productCategory;

  ProviderProductRequest({
    this.command,
    this.country,
    this.version,
    this.productType,
    this.productCategory,
  });

  factory ProviderProductRequest.fromJson(Map<String, dynamic> json) =>
      ProviderProductRequest(
        command: json["command"],
        country: json["country"],
        version: json["version"],
        productType: json["productType"],
        productCategory: json["productCategory"],
      );

  Map<String, dynamic> toJson() => {
        "command": command,
        "country": country,
        "version": version,
        "productType": productType,
        "productCategory": productCategory,
      };
}
