import "dart:convert";

class GetProfileResponse {
  final String? id;
  final String? customId;
  final String? getProfileResponseId;
  final String? email;
  final String? title;
  final String? firstName;
  final String? lastName;
  final String? phoneNumber;
  final String? gender;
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
  final String? eduLevel;
  final bool? isDeleted;
  final bool? active;
  final bool? oldUser;
  final String? personalReferalCode;
  final String? referredByCode;
  final String? signedOnDevice;
  final String? referredByAnswer;
  final String? referredByOption;
  final String? accountType;
  final BvnData? bvnData;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? v;
  final int? profileProgress;

  GetProfileResponse({
    required this.id,
    required this.customId,
    required this.getProfileResponseId,
    required this.email,
    required this.title,
    required this.firstName,
    required this.lastName,
    required this.phoneNumber,
    required this.gender,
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
    required this.eduLevel,
    required this.isDeleted,
    required this.active,
    required this.oldUser,
    required this.personalReferalCode,
    required this.referredByCode,
    required this.signedOnDevice,
    required this.referredByAnswer,
    required this.referredByOption,
    required this.accountType,
    required this.bvnData,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
    required this.profileProgress,
  });

  factory GetProfileResponse.fromRawJson(String str) =>
      GetProfileResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory GetProfileResponse.fromJson(Map<String, dynamic> json) =>
      GetProfileResponse(
        id: json["_id"],
        customId: json["customId"],
        getProfileResponseId: json["id"],
        email: json["email"],
        title: json["title"],
        firstName: json["firstName"],
        lastName: json["lastName"],
        phoneNumber: json["phoneNumber"],
        gender: json["gender"],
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
        eduLevel: json["eduLevel"],
        isDeleted: json["isDeleted"],
        active: json["active"],
        oldUser: json["oldUser"],
        personalReferalCode: json["personalReferalCode"],
        referredByCode: json["referredByCode"],
        signedOnDevice: json["signedOnDevice"],
        referredByAnswer: json["referredByAnswer"],
        referredByOption: json["referredByOption"],
        accountType: json["accountType"],
        bvnData: json["bvnData"] == null
            ? null
            : BvnData.fromJson(json["bvnData"] as Map<String, dynamic>),
        createdAt: DateTime.parse(json["createdAt"]),
        updatedAt: DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        profileProgress: json["profileProgress"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "customId": customId,
        "id": getProfileResponseId,
        "email": email,
        "title": title,
        "firstName": firstName,
        "lastName": lastName,
        "phoneNumber": phoneNumber,
        "gender": gender,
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
        "eduLevel": eduLevel,
        "isDeleted": isDeleted,
        "active": active,
        "oldUser": oldUser,
        "personalReferalCode": personalReferalCode,
        "referredByCode": referredByCode,
        "signedOnDevice": signedOnDevice,
        "referredByAnswer": referredByAnswer,
        "referredByOption": referredByOption,
        "accountType": accountType,
        "bvnData": bvnData?.toJson(),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "profileProgress": profileProgress,
      };
}

class BvnData {
  final String bvn;
  final String firstName;
  final String lastName;
  final String middleName;
  final String gender;
  final DateTime dateOfBirth;
  final String phoneNumber;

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
        bvn: json["bvn"],
        firstName: json["firstName"],
        lastName: json["lastName"],
        middleName: json["middleName"],
        gender: json["gender"],
        dateOfBirth: DateTime.parse(json["dateOfBirth"]),
        phoneNumber: json["phoneNumber"],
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
