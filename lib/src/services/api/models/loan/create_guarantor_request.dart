import "dart:convert";

class CreateGuarantorRequest {
  final String title;
  final String firstName;
  final String lastName;
  final String email;
  final String phoneNumber;

  CreateGuarantorRequest({
    required this.title,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phoneNumber,
  });

  factory CreateGuarantorRequest.fromRawJson(String str) =>
      CreateGuarantorRequest.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CreateGuarantorRequest.fromJson(Map<String, dynamic> json) =>
      CreateGuarantorRequest(
        title: json["title"],
        firstName: json["firstName"],
        lastName: json["lastName"],
        email: json["email"],
        phoneNumber: json["phoneNumber"],
      );

  Map<String, dynamic> toJson() => {
        "title": title,
        "firstName": firstName,
        "lastName": lastName,
        "email": email,
        "phoneNumber": phoneNumber,
      };
}
