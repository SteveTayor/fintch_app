import "dart:convert";

class NextOfKinDetails {
  final String firstName;
  final String lastName;
  final String gender;
  final String relationship;
  final String email;
  final String phoneNumber;
  final String address;

  NextOfKinDetails({
    required this.firstName,
    required this.lastName,
    required this.gender,
    required this.relationship,
    required this.email,
    required this.phoneNumber,
    required this.address,
  });

  factory NextOfKinDetails.fromRawJson(String str) =>
      NextOfKinDetails.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory NextOfKinDetails.fromJson(Map<String, dynamic> json) =>
      NextOfKinDetails(
        firstName: json["firstName"],
        lastName: json["lastName"],
        gender: json["gender"],
        relationship: json["relationship"],
        email: json["email"],
        phoneNumber: json["phoneNumber"],
        address: json["Address"],
      );

  Map<String, dynamic> toJson() => {
        "firstName": firstName,
        "lastName": lastName,
        "gender": gender,
        "relationship": relationship,
        "email": email,
        "phoneNumber": phoneNumber,
        "Address": address,
      };
}
