import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/route_config.dart";
import "../../login/views/login_screen.dart";
import "../../verify_account/views/verify_account_screen.dart";

final signUpProvider = ChangeNotifierProvider(
  (ref) => SignUpProvider(),
);

class SignUpProvider extends ChangeNotifier {
  final formKey = GlobalKey<FormState>();

  void onLogin() {
    navigator.pushNamed(LoginScreen.routeName);
  }

  void onSignUp() {
    navigator.pushNamed(VerifyAccountScreen.routeName);
  }
}
