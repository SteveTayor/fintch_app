import "dart:async";

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/utils/show_error.dart";
import "../../../../reuseable/utils/show_text.dart";
import "../../../../reuseable/utils/state_and_lgas.dart";
import "../../../../services/api/api_service.dart";
import "../../../../services/api/models/create_profile/create_profile_request.dart";
import "../../../../services/firebase/firebase_service.dart";
import "../../../more/transaction_pin/views/transaction_pin_screen.dart";
import "../../account_type/providers/account_type_provider.dart";
import "../../bvn_validation/providers/bvn_validation_provider.dart";

final personalInfoProvider = ChangeNotifierProvider(
  (ref) => PersonalInfoProvider(ref.read(apiServiceProvider), ref),
);

class PersonalInfoProvider extends ChangeNotifier {
  final ApiService _service;
  final Ref _ref;
  PersonalInfoProvider(this._service, this._ref) {
    var bvnDetails = _ref.read(bvnValidationProvider).bvnDetails;
    var email = FirebaseService.instance.auth.currentUser!.email;
    firstNameCtrl = TextEditingController(text: bvnDetails.firstName);
    lastNameCtrl = TextEditingController(text: bvnDetails.lastName);
    emailCtrl = TextEditingController(text: email);
    phoneCtrl = TextEditingController(text: bvnDetails.phoneNumber);
    genderCtrl = TextEditingController(text: bvnDetails.gender);
    bvnCtrl = TextEditingController(text: bvnDetails.bvn);
    dateOfBirthCtrl = TextEditingController(text: bvnDetails.dateOfBirth);
    countryCtrl = TextEditingController(text: "Nigeria");
  }

  final formKey = GlobalKey<FormState>();

  String? title;
  String? state;
  String? city;
  String? residentialStatus;
  String? whenDidYouMove;
  String? maritalStatus;
  String? educationalLevel;
  String? howDidYouHear;

  late final TextEditingController firstNameCtrl;
  late final TextEditingController lastNameCtrl;
  late final TextEditingController emailCtrl;
  late final TextEditingController phoneCtrl;
  late final TextEditingController genderCtrl;
  late final TextEditingController bvnCtrl;
  late final TextEditingController dateOfBirthCtrl;
  late final TextEditingController countryCtrl;

  final ninCtrl = TextEditingController();
  final addressCtrl = TextEditingController();
  final numberofDependantsCtrl = TextEditingController();
  final answerCtrl = TextEditingController();

  List<String> get states {
    return statesAndLgas.map<String>((obj) => obj["state"]! as String).toList();
  }

  List<String> cities = [];

  double answerOpacity = 0;

  void updateCities() {
    if (state == null) {
      cities = [];
      return;
    }
    var obj =
        statesAndLgas.firstWhere((obj) => (obj["state"]! as String) == state);
    cities = obj["lgas"]! as List<String>;
  }

  void onTitleChanged(String? value) {
    if (value == null) return;
    title = value;
    notifyListeners();
  }

  void onStateChanged(String? value) {
    if (value == null) return;
    state = value;
    city = null;
    notifyListeners();
    updateCities();
    notifyListeners();
  }

  void onCityChanged(String? value) {
    if (value == null) return;
    city = value;
    notifyListeners();
  }

  void onResidentialStatusChanged(String? value) {
    if (value == null) return;
    residentialStatus = value;
    notifyListeners();
  }

  void onWhenDidYouMoveChanged(String? value) {
    if (value == null) return;
    whenDidYouMove = value;
    notifyListeners();
  }

  void onMaritalStatusChanged(String? value) {
    if (value == null) return;
    maritalStatus = value;
    notifyListeners();
  }

  void onEducationalLevelChanged(String? value) {
    if (value == null) return;
    educationalLevel = value;
    notifyListeners();
  }

  void onHowDidYouHearChanged(String? value) {
    if (value == null || howDidYouHear == value) return;
    howDidYouHear = value;
    answerCtrl.clear();
    answerOpacity = value == "From a friend" ? 0 : 1;
    notifyListeners();
  }

  Future<void> onSaveAndContinue() async {
    bool isValid = formKey.currentState?.validate() ?? false;
    if (!isValid) return showErrorText("All fields are required");
    try {
      await _service.createProfile(
        CreateProfileRequest(
          title: title!,
          email: emailCtrl.text,
          phoneNumber: phoneCtrl.text,
          firstName: firstNameCtrl.text,
          lastName: lastNameCtrl.text,
          avatar: null,
          bvn: bvnCtrl.text,
          nin: ninCtrl.text.trim(),
          dob: dateOfBirthCtrl.text,
          address: addressCtrl.text.trim(),
          country: countryCtrl.text,
          state: state,
          city: city,
          residentialStatus: residentialStatus,
          maritalStatus: maritalStatus,
          noOfDependents: int.tryParse(numberofDependantsCtrl.text),
          wdymtta: null,
          yearYouMovedToCurrentAddress: whenDidYouMove,
          eduLevel: educationalLevel,
          referredByCode: howDidYouHear,
          signedOnDevice: "ios",
          gender: genderCtrl.text,
          referredByAnswer: answerCtrl.text,
          referredByOption: howDidYouHear,
          accountType: _ref.read(accountTypeProvider).accountType,
          bvnData: _ref.read(bvnValidationProvider).bvnDetails,
        ),
      );
      unawaited(navigator.pushReplacementNamed(TransactionPinScreen.routeName));
    } catch (e) {
      showError(e);
    }
  }
}
