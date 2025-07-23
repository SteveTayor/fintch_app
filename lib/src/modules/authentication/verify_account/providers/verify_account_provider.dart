import "dart:async";

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/loading/show_loading.dart";
import "../../../../reuseable/utils/exceptions/trade_lenda_exception.dart";
import "../../../../reuseable/utils/show_error.dart";
import "../../../../reuseable/utils/show_text.dart";
import "../../../../services/api/api_service.dart";
import "../../../../services/firebase/firebase_service.dart";
import "../../../profiles/bvn_validation/views/bvn_validation_screen.dart";
import "../../sign_up/providers/sign_up_provider.dart";

final verifyAccountProvider = Provider((ref) {
  var provider = VerifyAccountProvider(ref.read(apiServiceProvider), ref);
  ref.onDispose(provider.clear);
  return provider;
});

class VerifyAccountProvider {
  final ApiService _service;
  final Ref _ref;
  VerifyAccountProvider(this._service, this._ref);

  final otpCtrl = TextEditingController();

  Future<void> onChanged(String otp) async {
    if (otp.length == 6) await onVerifyAccount();
  }

  Future<void> onVerifyAccount() async {
    if (otpCtrl.text.length != 6) {
      return showErrorText("The otp should be six digits");
    }

    if (otpCtrl.text.isEmpty) {
      return showErrorText("Input the otp sent to your email or phone number");
    }

    try {
      showLoading("Verifying");
      FirebaseService.instance.auth.currentUser!.uid;
      var res = await _service.verifyOtp(
        otpCode: otpCtrl.text,
        uuid: FirebaseService.instance.uid!,
      );
      if (res.error) throw TradeLendaException(res.message);
      // unawaited(navigator.pushReplacementNamed(AccountTypeScreen.routeName));
      unawaited(navigator.pushNamed(BvnValidationScreen.routeName));

      clear();
    } catch (e) {
      cancelLoading();
      showError(e);
    }
  }

  Future<void> onResendVerificationCode() async {
    var req = _ref.read(signUpProvider).otpRequest;
    try {
      showLoading("Resending...");
      var res = await _service.sendOtp(
        email: req.email,
        firstName: req.firstName,
        phoneNumber: req.phoneNumber,
        uuid: req.uuid,
      );
      if (res.error) throw TradeLendaException(res.message);
      showText("OTP resent successfully");
      cancelLoading();
      // unawaited(navigator.
      // pushReplacementNamed(VerifyAccountScreen.routeName));
    } catch (e) {
      cancelLoading();
      showError(e);
    }
  }

  void clear() {
    otpCtrl.clear();
  }
}
