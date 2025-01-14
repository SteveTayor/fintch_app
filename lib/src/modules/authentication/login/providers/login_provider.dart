import "dart:async";

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/loading/show_loading.dart";
import "../../../../reuseable/utils/show_error.dart";
import "../../../../services/api/api_service.dart";
import "../../../../services/firebase/firebase_service.dart";
import "../../../dashboard/views/dashboard_screen.dart";
import "../../../more/set_transaction_pin/views/set_transaction_pin_screen.dart";
import "../../../profiles/account_type/views/account_type_screen.dart";
import "../../../profiles/business_details/views/business_details_screen.dart";

final loginProvider = ChangeNotifierProvider(
  (ref) => LoginProvider(ref.read(apiServiceProvider)),
);

class LoginProvider extends ChangeNotifier {
  final ApiService _service;
  LoginProvider(this._service);

  final formKey = GlobalKey<FormState>();

  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();

  bool rememberMe = false;

  String get _email => emailCtrl.text.trim();
  String get _password => passwordCtrl.text.trim();

  void onForgotPassword() {}

  void onSignUp() {}

  Future<void> onLogin() async {
    bool isValid = formKey.currentState?.validate() ?? false;
    if (!isValid) return;

    try {
      // login with firebase
      showLoading("Logging in");
      await FirebaseService.instance.login(email: _email, password: _password);

      // get user profle
      showLoading("Fetching your profile");
      var res = await _service.getProfile();
      if (res.id == null) {
        return unawaited(navigator.pushNamed(AccountTypeScreen.routeName));
      }
      // get buisness profile
      if (res.accountType == "Business") {
        showLoading("Fetching your business profile");
        var businessRes = await _service.getBusinessProfile();
        if (businessRes.id == null) {
          return unawaited(
            navigator.pushNamed(BusinessDetailsScreen.routeName),
          );
        }
      }
      // check if user has pin
      showLoading("Almost done...");
      var pinRes = await _service.checkTransactionPin();
      if (!pinRes.data.hasPin) {
        return unawaited(
          navigator.pushNamed(SetTransactionPinScreen.routeName),
        );
      }

      // get wallet balances

      // go to dashboard
      unawaited(navigator.pushNamed(DashboardScreen.routeName));
    } on Exception catch (e) {
      showError(e);
    }
  }
}
// email: bamideleefunnuga@gmail.com
// password: Janewonka@0055
//
