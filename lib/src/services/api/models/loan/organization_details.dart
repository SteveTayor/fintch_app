import "dart:convert";

class OrganizationDetails {
  final String? businessType;
  final String? businessName;
  final String? positionInOrg;
  final String? shareInOrg;
  final String? rcNum;
  final DateTime? establishmentDate;
  final String? businessAddress;
  final String? country;
  final String? state;
  final String? city;
  final String? ownedOrRented;
  final int? noOfOutlets;
  final int? totalEmployees;
  final String? salesMethod;
  final String? industry;
  final String? monthlySales;
  final String? monthlyExpenses;
  final String? businessDuration;
  final bool? womenLed;
  final bool? shariaCom;
  final String? tin;
  final bool? registered;
  final DateTime? whenDidYouMoveToThisBusinessLocation;
  final String? mamert;

  OrganizationDetails({
    required this.businessType,
    required this.businessName,
    required this.positionInOrg,
    required this.shareInOrg,
    required this.rcNum,
    required this.establishmentDate,
    required this.businessAddress,
    required this.country,
    required this.state,
    required this.city,
    required this.ownedOrRented,
    required this.noOfOutlets,
    required this.totalEmployees,
    required this.salesMethod,
    required this.industry,
    required this.monthlySales,
    required this.monthlyExpenses,
    required this.businessDuration,
    required this.womenLed,
    required this.shariaCom,
    required this.tin,
    required this.registered,
    required this.whenDidYouMoveToThisBusinessLocation,
    required this.mamert,
  });

  factory OrganizationDetails.fromRawJson(String str) =>
      OrganizationDetails.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory OrganizationDetails.fromJson(Map<String, dynamic> json) =>
      OrganizationDetails(
        businessType: json["businessType"],
        businessName: json["businessName"],
        positionInOrg: json["positionInOrg"],
        shareInOrg: json["shareInOrg"],
        rcNum: json["rcNum"],
        establishmentDate: json["establishmentDate"] != null
            ? DateTime.tryParse(json["establishmentDate"])
            : null,
        businessAddress: json["businessAddress"],
        country: json["country"],
        state: json["state"],
        city: json["city"],
        ownedOrRented: json["ownedOrRented"],
        noOfOutlets: json["NoOfOutlets"],
        totalEmployees: json["totalEmployees"],
        salesMethod: json["salesMethod"],
        industry: json["industry"],
        monthlySales: json["monthlySales"],
        monthlyExpenses: json["monthlyExpenses"],
        businessDuration: json["businessDuration"],
        womenLed: json["womenLed"],
        shariaCom: json["shariaCom"],
        tin: json["tin"],
        registered: json["registered"],
        whenDidYouMoveToThisBusinessLocation:
            json["whenDidYouMoveToThisBusinessLocation"] != null
                ? DateTime.tryParse(
                    json["whenDidYouMoveToThisBusinessLocation"])
                : null,
        mamert: json["MAMERT"],
      );

  Map<String, dynamic> toJson() => {
        "businessType": businessType,
        "businessName": businessName,
        "positionInOrg": positionInOrg,
        "shareInOrg": shareInOrg,
        "rcNum": rcNum,
        "establishmentDate": establishmentDate?.toIso8601String(),
        "businessAddress": businessAddress,
        "country": country,
        "state": state,
        "city": city,
        "ownedOrRented": ownedOrRented,
        "NoOfOutlets": noOfOutlets,
        "totalEmployees": totalEmployees,
        "salesMethod": salesMethod,
        "industry": industry,
        "monthlySales": monthlySales,
        "monthlyExpenses": monthlyExpenses,
        "businessDuration": businessDuration,
        "womenLed": womenLed,
        "shariaCom": shariaCom,
        "tin": tin,
        "registered": registered,
        "whenDidYouMoveToThisBusinessLocation":
            whenDidYouMoveToThisBusinessLocation?.toIso8601String(),
        "MAMERT": mamert,
      };
}
