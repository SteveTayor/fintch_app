import "dart:async";

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../configs/route_config.dart";
import "../../../reuseable/components/loading/show_loading.dart";
import "../../../reuseable/providers/global_provider.dart";
import "../../../reuseable/utils/show_error.dart";
import "../../../reuseable/utils/show_text.dart";
import "../../../services/api/api_service.dart";
import "../../../services/api/models/profile/create_next_of_kin_request.dart";
import "../../more/set_transaction_pin/views/set_transaction_pin_screen.dart";

final nextOfKinInfoProvider = ChangeNotifierProvider(
  (ref) => NextOfKinInfoProvider(
    ref.read(apiServiceProvider),
    ref,
  ),
);

class NextOfKinInfoProvider extends ChangeNotifier {
  final ApiService _service;
  final Ref _ref;
  NextOfKinInfoProvider(this._service, this._ref);

  final formKey = GlobalKey<FormState>();
  bool shouldUpdate = false;

  String? gender;
  String? relationship;

  final firstNameCtrl = TextEditingController();
  final lastNameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final addressCtrl = TextEditingController();

  void onGenderChanged(String? value) {
    if (value == null) return;
    gender = value;
    notifyListeners();
  }

  void onRelationshipChanged(String? value) {
    if (value == null) return;
    relationship = value;
    notifyListeners();
  }

  Future<void> onSaveAndContinue() async {
    bool isValid = formKey.currentState?.validate() ?? false;
    if (!isValid) return showErrorText("All fields are required");

    try {
      showLoading("Uploading");
      await _service.createNextOfKin(
        CreateNextOfKinRequest(
          firstName: firstNameCtrl.text.trim(),
          lastName: lastNameCtrl.text.trim(),
          gender: gender!,
          relationship: relationship!,
          email: emailCtrl.text.trim(),
          phoneNumber: phoneCtrl.text.trim(),
          address: addressCtrl.text.trim(),
        ),
      );
      if (shouldUpdate) {
        // await _ref.read(globalProvider.notifier).getLoanDetails();
        await _ref.read(globalProvider.notifier).getLoanDetails();
        showText("Next of kin updated successfully");
        return navigator.pop();
      }
      unawaited(
        navigator.pushNamedAndRemoveUntil(
          SetTransactionPinScreen.routeName,
          (_) => false,
        ),
      );
      showText("Next of kin added successfully");
    } catch (e) {
      showError(e);
    }
  }
}
