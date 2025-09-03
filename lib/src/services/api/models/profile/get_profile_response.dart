import "dart:convert";

import "package:flutter/material.dart";

import "../bvn/bvn_response.dart";

class GetProfileResponse {
  final String? id;
  final String? customId;
  final String? getUserProfileResponseId;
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
  final NotificationSettings? notificationSettings;
  final String? referredByAnswer;
  final String? referredByOption;
  final String? accountType;
  final BvnData? bvnData;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? v;
  final int? profileProgress;
  bool? isLivenessDone;

  GetProfileResponse({
    required this.id,
    required this.customId,
    required this.getUserProfileResponseId,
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
    required this.notificationSettings,
    required this.referredByAnswer,
    required this.referredByOption,
    required this.accountType,
    required this.bvnData,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
    required this.profileProgress,
    required this.isLivenessDone,
  });

  factory GetProfileResponse.fromRawJson(String str) =>
      GetProfileResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());
  factory GetProfileResponse.fromJson(Map<String, dynamic> json) {
    try {
      return GetProfileResponse(
        id: json["_id"],
        customId: json["customId"],
        getUserProfileResponseId: json["id"],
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
        referredByCode: json[" referredByCode"] ?? "",
        signedOnDevice: json["signedOnDevice"],
        notificationSettings: json["notificationSettings"] == null
            ? null
            : NotificationSettings.fromJson(json["notificationSettings"]),
        referredByAnswer: json["referredByAnswer"] ?? "",
        referredByOption: json["referredByOption"] ?? "",
        accountType: json["accountType"],
        bvnData: json["bvnData"] == null
            ? null
            : BvnData.fromJson(json["bvnData"] as Map<String, dynamic>),
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.tryParse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.tryParse(json["updatedAt"]),
        v: json["__v"],
        profileProgress: json["profileProgress"],
        isLivenessDone: json["isLivenessDone"],
      );
    } catch (e, stack) {
      debugPrint("⚠️ GetProfileResponse.fromJson error: $e");
      debugPrint(stack.toString());
      return GetProfileResponse(
        id: null,
        customId: null,
        getUserProfileResponseId: null,
        email: null,
        title: null,
        firstName: null,
        lastName: null,
        phoneNumber: null,
        gender: null,
        avatar: null,
        bvn: null,
        nin: null,
        dob: null,
        address: null,
        country: null,
        state: null,
        city: null,
        residentialStatus: null,
        maritalStatus: null,
        noOfDependents: null,
        wdymtta: null,
        eduLevel: null,
        isDeleted: null,
        active: null,
        oldUser: null,
        personalReferalCode: null,
        referredByCode: null,
        signedOnDevice: null,
        notificationSettings: null,
        referredByAnswer: null,
        referredByOption: null,
        accountType: null,
        bvnData: null,
        createdAt: null,
        updatedAt: null,
        v: null,
        profileProgress: null,
        isLivenessDone: null,
      );
    }
  }

  Map<String, dynamic> toJson() => {
        "_id": id,
        "customId": customId,
        "id": getUserProfileResponseId,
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
        " referredByCode": referredByCode,
        "signedOnDevice": signedOnDevice,
        "notificationSettings": notificationSettings?.toJson(),
        "referredByAnswer": referredByAnswer,
        "referredByOption": referredByOption,
        "accountType": accountType,
        "bvnData": bvnData?.toJson(),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "profileProgress": profileProgress,
        "isLivenessDone": isLivenessDone,
      };
}

class NotificationSettings {
  final bool desktopNotification;
  final bool emailNotification;
  final bool loanApproval;
  final bool transactions;

  NotificationSettings({
    required this.desktopNotification,
    required this.emailNotification,
    required this.loanApproval,
    required this.transactions,
  });

  factory NotificationSettings.fromRawJson(String str) =>
      NotificationSettings.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory NotificationSettings.fromJson(Map<String, dynamic> json) =>
      NotificationSettings(
        desktopNotification: json["desktopNotification"] ?? "",
        emailNotification: json["emailNotification"] ?? "",
        loanApproval: json["loanApproval"] ?? "",
        transactions: json["transactions"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "desktopNotification": desktopNotification,
        "emailNotification": emailNotification,
        "loanApproval": loanApproval,
        "transactions": transactions,
      };
}
