import "dart:convert";

class UpdateFirebasePhoneRequest {
  final String phoneNumber;
  final String uuid;

  UpdateFirebasePhoneRequest({
    required this.phoneNumber,
    required this.uuid,
  });

  factory UpdateFirebasePhoneRequest.fromRawJson(String str) =>
      UpdateFirebasePhoneRequest.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory UpdateFirebasePhoneRequest.fromJson(Map<String, dynamic> json) =>
      UpdateFirebasePhoneRequest(
        phoneNumber: json["phoneNumber"],
        uuid: json["uuid"],
      );

  Map<String, dynamic> toJson() => {
        "phoneNumber": phoneNumber,
        "uuid": uuid,
      };
}
