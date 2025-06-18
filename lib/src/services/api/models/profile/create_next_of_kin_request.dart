import "dart:convert";

class CreateNextOfKinRequest {
  final String firstName;
  final String lastName;
  final String gender;
  final String relationship;
  final String email;
  final String phoneNumber;
  final String address;

  CreateNextOfKinRequest({
    required this.firstName,
    required this.lastName,
    required this.gender,
    required this.relationship,
    required this.email,
    required this.phoneNumber,
    required this.address,
  });

  factory CreateNextOfKinRequest.fromRawJson(String str) =>
      CreateNextOfKinRequest.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CreateNextOfKinRequest.fromJson(Map<String, dynamic> json) =>
      CreateNextOfKinRequest(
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
