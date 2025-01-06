import "dart:convert";

class VerifyOtpRequest {
  final String otpCode;
  final String uuid;

  VerifyOtpRequest({
    required this.otpCode,
    required this.uuid,
  });

  factory VerifyOtpRequest.fromRawJson(String str) =>
      VerifyOtpRequest.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory VerifyOtpRequest.fromJson(Map<String, dynamic> json) =>
      VerifyOtpRequest(
        otpCode: json["otpCode"],
        uuid: json["uuid"],
      );

  Map<String, dynamic> toJson() => {
        "otpCode": otpCode,
        "uuid": uuid,
      };
}
