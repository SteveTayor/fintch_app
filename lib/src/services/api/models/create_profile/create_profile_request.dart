import "dart:convert";

import "../bvn/bvn_response.dart";

class CreateProfileRequest {
  final String title;
  final String email;
  final String phoneNumber;
  final String firstName;
  final String lastName;
  final String? avatar;
  final String? bvn;
  final String? nin;
  final String? dob;
  final String? address;
  final String? country;
  final String? state;
  final String? city;
  final String? residentialStatus;
  final String? maritalStatus;
  final int? noOfDependents;
  final String? wdymtta;
  final String? yearYouMovedToCurrentAddress;
  final String? eduLevel;
  final String? referredByCode;
  final String? signedOnDevice;
  final String? gender;
  final String? referredByAnswer;
  final String? referredByOption;
  final String? accountType;
  final BvnData? bvnData;

  CreateProfileRequest({
    required this.title,
    required this.email,
    required this.phoneNumber,
    required this.firstName,
    required this.lastName,
    required this.avatar,
    required this.bvn,
    required this.nin,
    required this.dob,
    required this.address,
    required this.country,
    required this.state,
    required this.city,
    required this.residentialStatus,
    required this.maritalStatus,
    required this.noOfDependents,
    required this.wdymtta,
    required this.yearYouMovedToCurrentAddress,
    required this.eduLevel,
    required this.referredByCode,
    required this.signedOnDevice,
    required this.gender,
    required this.referredByAnswer,
    required this.referredByOption,
    required this.accountType,
    required this.bvnData,
  });

  factory CreateProfileRequest.fromRawJson(String str) =>
      CreateProfileRequest.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CreateProfileRequest.fromJson(Map<String, dynamic> json) =>
      CreateProfileRequest(
        title: json["title"],
        email: json["email"],
        phoneNumber: json["phoneNumber"],
        firstName: json["firstName"],
        lastName: json["lastName"],
        avatar: json["avatar"],
        bvn: json["bvn"],
        nin: json["nin"],
        dob: json["dob"],
        address: json["address"],
        country: json["country"],
        state: json["state"],
        city: json["city"],
        residentialStatus: json["residentialStatus"],
        maritalStatus: json["maritalStatus"],
        noOfDependents: json["NoOfDependents"],
        wdymtta: json["wdymtta"],
        yearYouMovedToCurrentAddress: json["yearYouMovedToCurrentAddress"],
        eduLevel: json["eduLevel"],
        referredByCode: json["referredByCode"],
        signedOnDevice: json["signedOnDevice"],
        gender: json["gender"],
        referredByAnswer: json["referredByAnswer"],
        referredByOption: json["referredByOption"],
        accountType: json["accountType"],
        bvnData: BvnData.fromJson(json["bvnData"]),
      );

  Map<String, dynamic> toJson() => {
        "title": title,
        "email": email,
        "phoneNumber": phoneNumber,
        "firstName": firstName,
        "lastName": lastName,
        "avatar": avatar,
        "bvn": bvn,
        "nin": nin,
        "dob": dob,
        "address": address,
        "country": country,
        "state": state,
        "city": city,
        "residentialStatus": residentialStatus,
        "maritalStatus": maritalStatus,
        "NoOfDependents": noOfDependents,
        "wdymtta": wdymtta,
        "yearYouMovedToCurrentAddress": yearYouMovedToCurrentAddress,
        "eduLevel": eduLevel,
        "referredByCode": referredByCode,
        "signedOnDevice": signedOnDevice,
        "gender": gender,
        "referredByAnswer": referredByAnswer,
        "referredByOption": referredByOption,
        "accountType": accountType,
        "bvnData": bvnData?.toJson(),
      };
}
