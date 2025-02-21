import "dart:convert";

class GuarantorModel {
  final String id;
  final String userId;
  final String title;
  final String firstName;
  final String lastName;
  final String email;
  final String phoneNumber;
  final String status;
  final bool oldUser;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int v;
  final String? address;
  final String? city;
  final String? country;
  final String? occupation;
  final String? roleInCompany;
  final String? state;

  GuarantorModel({
    required this.id,
    required this.userId,
    required this.title,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phoneNumber,
    required this.status,
    required this.oldUser,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
    this.address,
    this.city,
    this.country,
    this.occupation,
    this.roleInCompany,
    this.state,
  });

  factory GuarantorModel.fromRawJson(String str) =>
      GuarantorModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory GuarantorModel.fromJson(Map<String, dynamic> json) => GuarantorModel(
        id: json["_id"],
        userId: json["userId"],
        title: json["title"],
        firstName: json["firstName"],
        lastName: json["lastName"],
        email: json["email"],
        phoneNumber: json["phoneNumber"],
        status: json["status"],
        oldUser: json["oldUser"],
        createdAt: DateTime.parse(json["createdAt"]),
        updatedAt: DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        address: json["address"],
        city: json["city"],
        country: json["country"],
        occupation: json["occupation"],
        roleInCompany: json["roleInCompany"],
        state: json["state"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "userId": userId,
        "title": title,
        "firstName": firstName,
        "lastName": lastName,
        "email": email,
        "phoneNumber": phoneNumber,
        "status": status,
        "oldUser": oldUser,
        "createdAt": createdAt.toIso8601String(),
        "updatedAt": updatedAt.toIso8601String(),
        "__v": v,
        "address": address,
        "city": city,
        "country": country,
        "occupation": occupation,
        "roleInCompany": roleInCompany,
        "state": state,
      };
}
