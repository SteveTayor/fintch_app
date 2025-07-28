import "dart:convert";

class BvnResponse {
  final BvnData? validBvnResult;
  final bool error;
  final String? message;

  BvnResponse({
    required this.validBvnResult,
    required this.error,
    required this.message,
  });

  factory BvnResponse.fromRawJson(String str) =>
      BvnResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory BvnResponse.fromJson(Map<String, dynamic> json) => BvnResponse(
        validBvnResult: json["validateBvnResult"] == null
            ? null
            : BvnData.fromJson(json["validateBvnResult"]),
        error: json["error"],
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "validateBvnResult": validBvnResult?.toJson(),
        "error": error,
        "message": message,
      };
}

class BvnData {
  final String? bvn;
  final String? firstName;
  final String? lastName;
  final String? middleName;
  final String? gender;
  final String? dateOfBirth;
  final String? phoneNumber;

  BvnData({
    required this.bvn,
    required this.firstName,
    required this.lastName,
    required this.middleName,
    required this.gender,
    required this.dateOfBirth,
    required this.phoneNumber,
  });

  factory BvnData.fromRawJson(String str) => BvnData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory BvnData.fromJson(Map<String, dynamic> json) => BvnData(
        bvn: json["bvn"] ?? "",
        firstName: json["firstName"] ?? "",
        lastName: json["lastName"] ?? "",
        middleName: json["middleName"] ?? "",
        gender: json["gender"] ?? "",
        dateOfBirth: json["dateOfBirth"] ?? "",
        phoneNumber: json["phoneNumber"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "bvn": bvn,
        "firstName": firstName,
        "lastName": lastName,
        "middleName": middleName,
        "gender": gender,
        "dateOfBirth": dateOfBirth,
        "phoneNumber": phoneNumber,
      };
}
