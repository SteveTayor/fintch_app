import "dart:async";

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/loading/show_loading.dart";
import "../../../../reuseable/providers/global_provider.dart";
import "../../../../reuseable/utils/extensions/date_time_extension.dart";
import "../../../../reuseable/utils/show_error.dart";
import "../../../../reuseable/utils/show_text.dart";
import "../../../../reuseable/utils/state_and_lgas.dart";
import "../../../../services/api/api_service.dart";
import "../../../../services/api/models/business_profile/create_business_profile_request.dart";
import "../../../more/set_transaction_pin/views/set_transaction_pin_screen.dart";
import "../../next_of_kin_info/views/next_of_kin_info_screen.dart";

final businessDetailsProvider = ChangeNotifierProvider(
  (ref) => BusinessDetailsProvider(
    ref.read(apiServiceProvider),
    ref,
  ),
);

class BusinessDetailsProvider extends ChangeNotifier {
  final ApiService _service;
  // ignore: unused_field
  final Ref _ref;
  BusinessDetailsProvider(this._service, this._ref);

  final formKey = GlobalKey<FormState>();
  bool shouldUpdate = false;

  final businessNameCtrl = TextEditingController();
  final positionInOrgCtrl = TextEditingController();
  final shareInOrgCtrl = TextEditingController();
  final rcNumberCtrl = TextEditingController();
  final establishmentCtrl = TextEditingController();
  final businessAddressCtrl = TextEditingController();
  final countryCtrl = TextEditingController(text: "Nigeria");
  final numberOfOutletsCtrl = TextEditingController();
  final totalEmployeesCtrl = TextEditingController();
  final monthlySalesCtrl = TextEditingController();
  final monthlyExpensesCtrl = TextEditingController();
  final tinCtrl = TextEditingController();
  final mamertCtrl = TextEditingController();
  final whenDidYouMoveCtrl = TextEditingController();

  String? businessType;
  String? businessState;
  String? businessCity;
  String? ownedOrRented;
  String? salesMethod;
  String? industryType;
  String? businessDuration;

  bool? isWomenLed;
  bool? isShariaCom;
  bool? isRegistered;

  DateTime? pickedEstablishmentDate;
  DateTime? pickedWhenDidYouMoveDate;

  List<String> businessCities = [];

  List<String> get businessStates {
    return statesAndLgas.map<String>((obj) => obj["state"]! as String).toList();
  }

  void onBusinessTypeChanged(String? value) {
    if (value == null) return;
    businessType = value;
    notifyListeners();
  }

  void updateBusinessCities() {
    if (businessState == null) {
      businessCities = [];
      return;
    }
    var obj = statesAndLgas
        .firstWhere((obj) => (obj["state"]! as String) == businessState);
    businessCities = obj["lgas"]! as List<String>;
  }

  void onBusinessStateChanged(String? value) {
    if (value == null) return;
    businessState = value;
    businessCity = null;
    notifyListeners();
    updateBusinessCities();
    notifyListeners();
  }

  void onBusinessCityChanged(String? value) {
    if (value == null) return;
    businessCity = value;
    notifyListeners();
  }

  void onOwnedOrRentedChanged(String? value) {
    if (value == null) return;
    ownedOrRented = value;
    notifyListeners();
  }

  void onSalesMethodChanged(String? value) {
    if (value == null) return;
    salesMethod = value;
    notifyListeners();
  }

  void onIndustryTypeChanged(String? value) {
    if (value == null) return;
    industryType = value;
    notifyListeners();
  }

  void onBusinessDurationChanged(String? value) {
    if (value == null) return;
    businessDuration = value;
    notifyListeners();
  }

  void onisWomenLedChanged(bool? value) {
    if (value == null) return;
    isWomenLed = value;
    notifyListeners();
  }

  void onIsShariaComChanged(bool? value) {
    if (value == null) return;
    isShariaCom = value;
    notifyListeners();
  }

  void onIsRegisteredChanged(bool? value) {
    if (value == null) return;
    isRegistered = value;
    notifyListeners();
  }

  Future<void> onEstablishmentDateTapped() async {
    pickedEstablishmentDate = await showDatePicker(
      initialDatePickerMode: DatePickerMode.year,
      context: navigator.context,
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
      currentDate: pickedEstablishmentDate,
    );
    if (pickedEstablishmentDate != null) {
      establishmentCtrl.text = pickedEstablishmentDate!.formatDateForUser;
    }
  }

  Future<void> onWhenDidYouMoveTapped() async {
    pickedWhenDidYouMoveDate = await showDatePicker(
      initialDatePickerMode: DatePickerMode.year,
      context: navigator.context,
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
      currentDate: pickedWhenDidYouMoveDate,
    );
    if (pickedWhenDidYouMoveDate != null) {
      whenDidYouMoveCtrl.text = pickedWhenDidYouMoveDate!.formatDateForUser;
    }
  }

  Future<void> onBusinessSaveAndContinue() async {
    bool isValid = formKey.currentState?.validate() ?? false;
    if (!isValid) return showErrorText("All fields are require");

    if (isWomenLed == null) {
      return showErrorText("Select your answer if this business is women led");
    }
    if (isShariaCom == null) {
      return showErrorText(
        "Select your answer if this business is part of Sharia com",
      );
    }
    if (isRegistered == null) {
      return showErrorText(
        "Select your answer if this business has been registered",
      );
    }

    try {
      showLoading("Creating Business Profile");
      await _service.createBusinessProfile(
        CreateBusinessProfileRequest(
          businessType: businessType!,
          businessName: businessNameCtrl.text.trim(),
          positionInOrg: positionInOrgCtrl.text.trim(),
          shareInOrg: shareInOrgCtrl.text.trim(),
          rcNum: rcNumberCtrl.text.trim(),
          establishmentDate: pickedEstablishmentDate!.formatDateForServer,
          businessAddress: businessAddressCtrl.text.trim(),
          country: countryCtrl.text.trim(),
          state: businessState!,
          city: businessCity!,
          ownedOrRented: ownedOrRented!,
          noOfOutlets: int.parse(numberOfOutletsCtrl.text.trim()),
          totalEmployees: int.parse(totalEmployeesCtrl.text.trim()),
          salesMethod: salesMethod!,
          industry: industryType!,
          monthlySales: monthlySalesCtrl.text.trim(),
          monthlyExpenses: monthlyExpensesCtrl.text.trim(),
          businessDuration: businessDuration!,
          womenLed: isWomenLed!,
          shariaCom: isShariaCom!,
          tin: tinCtrl.text.trim(),
          registered: isRegistered!,
          mamert: mamertCtrl.text.trim(),
          whenDidYouMoveToThisBusinessLocation:
              pickedWhenDidYouMoveDate!.formatDateForServer,
        ),
      );
      if (shouldUpdate) {
        await _ref.read(globalProvider.notifier).getLoanDetails();
        showText("Business details updated successfully");
        return navigator.pop();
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
