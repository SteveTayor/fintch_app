import "dart:async";
import "dart:io";

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/loading/show_loading.dart";
import "../../../../reuseable/providers/global_provider.dart";
import "../../../../reuseable/utils/show_error.dart";
import "../../../../reuseable/utils/show_text.dart";
import "../../../../reuseable/utils/state_and_lgas.dart";
import "../../../../services/api/api_service.dart";
import "../../../../services/api/models/profile/create_profile_request.dart";
import "../../../../services/api/models/profile/update_profile_request.dart";
import "../../../../services/firebase/firebase_service.dart";
import "../../account_type/providers/account_type_provider.dart";
import "../../business_details/views/business_details_screen.dart";
import "../../bvn_validation/providers/bvn_validation_provider.dart";
import "../../next_of_kin_info/views/next_of_kin_info_screen.dart";

final personalInfoProvider = ChangeNotifierProvider(
  (ref) => PersonalInfoProvider(ref.read(apiServiceProvider), ref),
);

class PersonalInfoProvider extends ChangeNotifier {
  final ApiService _service;
  final Ref _ref;
  PersonalInfoProvider(this._service, this._ref) {
    var bvnDetails = _ref.read(bvnValidationProvider).bvnDetails;
    var email = FirebaseService.instance.auth.currentUser!.email;
    firstNameCtrl = TextEditingController(text: bvnDetails?.firstName ?? "");
    lastNameCtrl = TextEditingController(text: bvnDetails?.lastName ?? "");
    emailCtrl = TextEditingController(text: email);
    phoneCtrl = TextEditingController(text: bvnDetails?.phoneNumber ?? "");
    genderCtrl = TextEditingController(text: bvnDetails?.gender ?? "");
    bvnCtrl = TextEditingController(text: bvnDetails?.bvn ?? "");
    dateOfBirthCtrl =
        TextEditingController(text: bvnDetails?.dateOfBirth ?? "");
    countryCtrl = TextEditingController(text: "Nigeria");
  }

  final formKey = GlobalKey<FormState>();

  bool shouldUpdate = false;
  String? accountType;

  String? title;
  String? state;
  String? city;
  String? residentialStatus;

  /// when did you move to that address
  String? wdymtta;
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

  String get _phoneNumber {
    var phone = phoneCtrl.text;
    var cutPhone = phone.substring(1, phone.length);
    return "+234$cutPhone";
  }

  // Use this to check if TradeLenda partner dropdown should show
  bool get showPartnersDropdown => howDidYouHearOption == "TradeLenda partner";

  // This is the original dropdown value (like "Social media", etc.)
  String? howDidYouHearOption;

  String? tradeLendaPartner;
  String? get referredByOption =>
      showPartnersDropdown ? "TradeLenda partner" : howDidYouHearOption;

  // void updateCities() {
  //   if (state == null) {
  //     cities = [];
  //     return;
  //   }
  //   var obj =
  //       statesAndLgas.firstWhere((obj) => (obj["state"]! as String) == state);
  //   cities = obj["lgas"]! as List<String>;
  // }

  void updateCities() {
    if (state == null) {
      cities = [];
      city = null;
      return;
    }

    var obj = statesAndLgas.firstWhere((obj) => obj["state"] == state);
    final newCities = obj["lgas"]! as List<String>;

    cities = newCities;

    // Fix: only assign city if it's valid
    if (city != null && !newCities.contains(city)) {
      debugPrint(
        "City '${city!}' not found in newCities list. Resetting to null.",
      );
      city = null;
    }
    notifyListeners();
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
    wdymtta = value;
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
    if (value == null || howDidYouHearOption == value) return;

    howDidYouHearOption = value;
    answerCtrl.clear();
    tradeLendaPartner = null;

    if (value == "TradeLenda partner") {
      howDidYouHear = null; // Wait for partner to be selected
    } else {
      howDidYouHear = value;
    }

    answerOpacity = value == "From a friend" ? 0 : 1;
    notifyListeners();
  }

  void onTradeLendaPartnerChanged(String? value) {
    tradeLendaPartner = value;
    answerCtrl.text = value ?? "";
    howDidYouHear = value; //
    notifyListeners();
  }

  Future<void> onUpdate() async {
    bool isValid = formKey.currentState?.validate() ?? false;
    if (!isValid) return showErrorText("All fields are required");

    try {
      showLoading("Updating your profile");
      await _service.updateProfile(
        UpdateProfileRequest(
          title: title!,
          email: emailCtrl.text,
          firstName: firstNameCtrl.text,
          lastName: lastNameCtrl.text,
          phoneNumber: phoneCtrl.text,
          gender: genderCtrl.text,
          bvn: bvnCtrl.text,
          nin: ninCtrl.text,
          dob: dateOfBirthCtrl.text.split("T").first,
          address: addressCtrl.text,
          country: countryCtrl.text,
          state: state!,
          city: city!,
          maritalStatus: maritalStatus!,
          noOfDependents: int.tryParse(numberofDependantsCtrl.text)!,
          wdymtta: wdymtta!,
          eduLevel: educationalLevel!,
        ),
      );
      showText("Profile updated successfully");
      await _ref.read(globalProvider.notifier).getLoanDetails();
      navigator.pop();
    } catch (e) {
      showError(e);
    }
  }

  Future<void> onSaveAndContinue() async {
    bool isValid = formKey.currentState?.validate() ?? false;
    if (!isValid) return showErrorText("All fields are required");
    try {
      var accountType = _ref.read(accountTypeProvider).accountType;
      showLoading("Creating your profile");
      await _service.createProfile(
        CreateProfileRequest(
          title: title!,
          email: emailCtrl.text,
          phoneNumber: _phoneNumber,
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
          wdymtta: wdymtta,
          eduLevel: educationalLevel,
          referredByCode: howDidYouHear == tradeLendaPartner
              ? "TradeLenda partner"
              : howDidYouHear,
          signedOnDevice: Platform.isAndroid ? "android" : "ios",
          gender: genderCtrl.text,
          referredByAnswer: answerCtrl.text,
          referredByOption: referredByOption,
          accountType: accountType,
          bvnData: _ref.read(bvnValidationProvider).bvnDetails,
        ),
      );
      showText("Profile created successfully");
      if (accountType == "Business") {
        unawaited(
          navigator.pushNamedAndRemoveUntil(
            BusinessDetailsScreen.routeName,
            (_) => false,
          ),
        );
        return;
      }
      // unawaited(
      //   navigator.pushNamedAndRemoveUntil(
      //     SetTransactionPinScreen.routeName,
      //     (_) => false,
      //   ),
      // );

      unawaited(
        navigator.pushNamedAndRemoveUntil(
          NextOfKinInfoScreen.routeName,
          (_) => false,
        ),
      );
    } catch (e) {
      showError(e);
    }
  }
}
