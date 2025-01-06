import "dart:async";
import "dart:developer";

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/loading/show_loading.dart";
import "../../../../reuseable/utils/exceptions/trade_lenda_exception.dart";
import "../../../../reuseable/utils/show_error.dart";
import "../../../../reuseable/utils/show_text.dart";
import "../../../../services/api/api_service.dart";
import "../../../../services/api/models/send_otp/send_otp_request.dart";
import "../../../../services/firebase/firebase_service.dart";
import "../../login/views/login_screen.dart";
import "../../verify_account/views/verify_account_screen.dart";

final signUpProvider = ChangeNotifierProvider(
  (ref) => SignUpProvider(ref.read(apiServiceProvider)),
);

class SignUpProvider extends ChangeNotifier {
  final ApiService _service;
  SignUpProvider(this._service);

  final formKey = GlobalKey<FormState>();

  final firstNameCtrl = TextEditingController();
  final lastNameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();
  final referralCodeCtrl = TextEditingController();

  bool hasReadTAndC = false;

  String get _firstName => firstNameCtrl.text;
  String get _lastName => lastNameCtrl.text;
  String get _email => emailCtrl.text;
  String get _phoneNumber {
    var phone = phoneCtrl.text.trim();
    if (phone.startsWith("0")) {
      phone = phone.substring(1, phone.length);
    }
    return "+234$phone";
  }

  late SendOtpRequest otpRequest;

  void onTAndCChanged(bool? value) {
    if (value == null) return;
    hasReadTAndC = value;
    notifyListeners();
  }

  void onLogin() {
    navigator.pushNamed(LoginScreen.routeName);
  }

  Future<void> onSignUp() async {
    bool isValid = formKey.currentState?.validate() ?? false;
    if (!isValid) return;
    if (!hasReadTAndC) {
      return showErrorText("You have not read the Terms and Conditions");
    }

    try {
      showLoading("Creating your account");
      // add create user with email and password from firebase
      var user = await FirebaseService.instance.signUp(
        email: emailCtrl.text.trim(),
        password: passwordCtrl.text.trim(),
      );
      var uuid = user.user!.uid;
      showLoading("Updating your details");
      // call update firebase phone endpoint
      var res = await _service.updateFirebasePhone(_phoneNumber, uuid);
      if (res.error) {
        await user.user!.delete();
        throw TradeLendaException(res.message);
      }
      // use the sdk to update their profile display name
      await FirebaseService.instance
          .updateDisplayName("$_firstName $_lastName");
      // send otp with const payload =
      showLoading("Sending otp");
      await _service.sendOtp(
        email: _email,
        firstName: _firstName,
        phoneNumber: _phoneNumber,
        uuid: uuid,
      );
      otpRequest = SendOtpRequest(
        email: _email,
        firstName: _firstName,
        phoneNumber: _phoneNumber,
        uuid: uuid,
      );
      showText("OTP sent successfully");
      unawaited(navigator.pushReplacementNamed(VerifyAccountScreen.routeName));
      clear();
    } on Exception catch (e) {
      log(e.toString());
      showError(e);
    }
  }

  void clear() {
    firstNameCtrl.clear();
    lastNameCtrl.clear();
    emailCtrl.clear();
    phoneCtrl.clear();
    passwordCtrl.clear();
    referralCodeCtrl.clear();
    hasReadTAndC = false;
    notifyListeners();
  }
}
