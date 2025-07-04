class ElectricityProviderRequest {
  final String? command;
  final String? country;
  final String? version;
  final String? productCategory;

  ElectricityProviderRequest({
    this.command,
    this.country,
    this.version,
    this.productCategory,
  });

  factory ElectricityProviderRequest.fromJson(Map<String, dynamic> json) =>
      ElectricityProviderRequest(
        command: json["command"],
        country: json["country"],
        version: json["version"],
        productCategory: json["productCategory"],
      );

  Map<String, dynamic> toJson() => {
        "command": command,
        "country": country,
        "version": version,
        "productCategory": productCategory,
      };
}
