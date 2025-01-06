import "dart:convert";

class SendOtpRequest {
  final String email;
  final String firstName;
  final String phoneNumber;
  final String uuid;

  SendOtpRequest({
    required this.email,
    required this.firstName,
    required this.phoneNumber,
    required this.uuid,
  });

  factory SendOtpRequest.fromRawJson(String str) =>
      SendOtpRequest.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SendOtpRequest.fromJson(Map<String, dynamic> json) => SendOtpRequest(
        email: json["email"],
        firstName: json["firstName"],
        phoneNumber: json["phoneNumber"],
        uuid: json["uuid"],
      );

  Map<String, dynamic> toJson() => {
        "email": email,
        "firstName": firstName,
        "phoneNumber": phoneNumber,
        "uuid": uuid,
      };
}
