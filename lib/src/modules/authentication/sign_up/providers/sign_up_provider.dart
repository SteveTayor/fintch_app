import "dart:async";
import "dart:developer";

import "package:firebase_auth/firebase_auth.dart";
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
import "../../../profiles/account_type/views/account_type_screen.dart";
import "../../../profiles/bvn_validation/views/bvn_validation_screen.dart";
import "../../login/views/login_screen.dart";
import "../views/components/signup_successfull_screen.dart";

final signUpProvider = ChangeNotifierProvider(
  (ref) => SignUpProvider(ref.read(apiServiceProvider)),
);

class SignUpProvider extends ChangeNotifier {
  final ApiService _service;
  SignUpProvider(this._service) {
    firstNameCtrl.addListener(_onTextChanged);
    lastNameCtrl.addListener(_onTextChanged);
    emailCtrl.addListener(_onTextChanged);
    phoneCtrl.addListener(_onTextChanged);
    passwordCtrl.addListener(_onTextChanged);
  }

  void _onTextChanged() {
    notifyListeners();
  }

  final formKey = GlobalKey<FormState>();

  final firstNameCtrl = TextEditingController();
  final lastNameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();
  final referralCodeCtrl = TextEditingController();

  bool hasReadTAndC = false;

  bool get isEnabled {
    return firstNameCtrl.text.trim().isNotEmpty &&
        lastNameCtrl.text.trim().isNotEmpty &&
        emailCtrl.text.trim().isNotEmpty &&
        phoneCtrl.text.trim().isNotEmpty &&
        passwordCtrl.text.trim().isNotEmpty &&
        hasReadTAndC;
  }

  String get _firstName => firstNameCtrl.text;
  String get _lastName => lastNameCtrl.text;
  // String get _email => emailCtrl.text;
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

  void onSuccess() {
    navigator.pushReplacementNamed(BvnValidationScreen.routeName);
  }

  Future<void> _deleteFirebaseAccount(UserCredential user) async {
    await user.user!.delete();
  }

  Future<void> onSignUp() async {
    bool isValid = formKey.currentState?.validate() ?? false;
    if (!isValid) return;
    if (!hasReadTAndC) {
      return showErrorText("You have not read the Terms and Conditions");
    }
    unawaited(navigator.pushReplacementNamed(SignupSuccessfulScreen.routeName));

    //   try {
    //     showLoading("Creating your account");
    //     // add create user with email and password from firebase
    //     var user = await FirebaseService.instance.signUp(
    //       email: emailCtrl.text.trim(),
    //       password: passwordCtrl.text.trim(),
    //     );
    //     var uuid = user.user!.uid;
    //     showLoading("Updating your details");
    //     // call update firebase phone endpoint
    //     var res = await _service.updateFirebasePhone(_phoneNumber, uuid);
    //     if (res.error) {
    //       await _deleteFirebaseAccount(user);
    //       throw TradeLendaException(res.message);
    //     }
    //     // use the sdk to update their profile display name
    //     await FirebaseService.instance
    //         .updateDisplayName("$_firstName $_lastName");
    //     // send otp with const payload =
    //     // showLoading("Sending otp");
    //     // var otpRes = await _service.sendOtp(
    //     //   email: _email,
    //     //   firstName: _firstName,
    //     //   phoneNumber: _phoneNumber,
    //     //   uuid: uuid,
    //     // );

    //     // if (otpRes.error) {
    //     //   await _deleteFirebaseAccount(user);
    //     //   throw TradeLendaException("Otp sending failed, please try again");
    //     // }
    //     // otpRequest = SendOtpRequest(
    //     //   email: _email,
    //     //   firstName: _firstName,
    //     //   phoneNumber: _phoneNumber,
    //     //   uuid: uuid,
    //     // );
    //     // showText("OTP sent successfully");
    //     // unawaited(navigator.
    //     // pushReplacementNamed(VerifyAccountScreen.routeName));
    //     // unawaited(navigator.pushReplacementNamed(AccountTypeScreen.routeName));
    //     unawaited(
    //         navigator.pushReplacementNamed(SignupSuccessfulScreen.routeName));

    //     dispose();
    //   } on Exception catch (e) {
    //     log(e.toString());
    //     showError(e);
    //   }
  }

  @override
  void dispose() {
    firstNameCtrl.removeListener(_onTextChanged);
    lastNameCtrl.removeListener(_onTextChanged);
    emailCtrl.removeListener(_onTextChanged);
    phoneCtrl.removeListener(_onTextChanged);
    passwordCtrl.removeListener(_onTextChanged);

    firstNameCtrl.dispose();
    lastNameCtrl.dispose();
    emailCtrl.dispose();
    phoneCtrl.dispose();
    passwordCtrl.dispose();
    referralCodeCtrl.dispose();
    super.dispose();
  }
}
