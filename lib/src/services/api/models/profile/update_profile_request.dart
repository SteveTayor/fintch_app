import "dart:convert";

class UpdateProfileRequest {
  final String title;
  final String email;
  final String firstName;
  final String lastName;
  final String phoneNumber;
  final String gender;
  final String bvn;
  final String nin;
  final String dob;
  final String address;
  final String country;
  final String state;
  final String city;
  final String maritalStatus;
  final int noOfDependents;
  final String wdymtta;
  final String eduLevel;

  UpdateProfileRequest({
    required this.title,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.phoneNumber,
    required this.gender,
    required this.bvn,
    required this.nin,
    required this.dob,
    required this.address,
    required this.country,
    required this.state,
    required this.city,
    required this.maritalStatus,
    required this.noOfDependents,
    required this.wdymtta,
    required this.eduLevel,
  });

  factory UpdateProfileRequest.fromRawJson(String str) =>
      UpdateProfileRequest.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory UpdateProfileRequest.fromJson(Map<String, dynamic> json) =>
      UpdateProfileRequest(
        title: json["title"],
        email: json["email"],
        firstName: json["firstName"],
        lastName: json["lastName"],
        phoneNumber: json["phoneNumber"],
        gender: json["gender"],
        bvn: json["bvn"],
        nin: json["nin"],
        dob: json["dob"],
        address: json["address"],
        country: json["country"],
        state: json["state"],
        city: json["city"],
        maritalStatus: json["maritalStatus"],
        noOfDependents: json["NoOfDependents"],
        wdymtta: json["wdymtta"],
        eduLevel: json["eduLevel"],
      );

  Map<String, dynamic> toJson() => {
        "title": title,
        "email": email,
        "firstName": firstName,
        "lastName": lastName,
        "phoneNumber": phoneNumber,
        "gender": gender,
        "bvn": bvn,
        "nin": nin,
        "dob": dob,
        "address": address,
        "country": country,
        "state": state,
        "city": city,
        "maritalStatus": maritalStatus,
        "NoOfDependents": noOfDependents,
        "wdymtta": wdymtta,
        "eduLevel": eduLevel,
      };
}
