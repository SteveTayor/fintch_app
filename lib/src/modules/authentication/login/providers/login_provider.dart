import "dart:async";

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/loading/show_loading.dart";
import "../../../../reuseable/utils/exceptions/trade_lenda_exception.dart";
import "../../../../reuseable/utils/show_error.dart";
import "../../../../services/api/api_service.dart";
import "../../../../services/firebase/firebase_service.dart";
import "../../../dashboard/views/dashboard_screen.dart";
import "../../../home/home/providers/home_provider.dart";
import "../../../more/set_transaction_pin/views/set_transaction_pin_screen.dart";
import "../../../profiles/account_type/views/account_type_screen.dart";
import "../../../profiles/business_details/views/business_details_screen.dart";

final loginProvider = ChangeNotifierProvider(
  (ref) => LoginProvider(ref.read(apiServiceProvider), ref),
);

class LoginProvider extends ChangeNotifier {
  final ApiService _service;
  final Ref _ref;
  LoginProvider(this._service, this._ref);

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

    var provider = _ref.read(homeProvider);

    try {
      // login with firebase
      showLoading("Logging in");
      await FirebaseService.instance.login(email: _email, password: _password);

      // get user profle
      showLoading("Fetching your profile");
      var profileRes = await _service.getProfile();
      if (profileRes.id == null) {
        return unawaited(navigator.pushNamed(AccountTypeScreen.routeName));
      }
      provider.userProfile = profileRes;

      // get buisness profile
      if (profileRes.accountType == "Business") {
        showLoading("Fetching your business profile");
        var businessRes = await _service.getBusinessProfile();
        if (businessRes.id == null) {
          return unawaited(
            navigator.pushNamed(BusinessDetailsScreen.routeName),
          );
        }
        provider.businessProfile = businessRes;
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
      showLoading("Getting your wallet");
      var walletRes = await _service.getWallet();
      if (walletRes.error) {
        throw TradeLendaException(
          "We couldn't get your wallet. "
          "Please contact support@tradelenda.com for assistance",
        );
      }
      _ref.read(homeProvider).wallet = walletRes;

      // go to dashboard
      // TODO(Mitchel): Make this a pushReplacement
      unawaited(navigator.pushNamed(DashboardScreen.routeName));
    } on Exception catch (e) {
      showError(e);
    }
  }
}
// email: bamideleefunnuga@gmail.com
// password: Janewonka@0055
//
