import "dart:async";
import "dart:developer";

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../reuseable/components/loading/show_loading.dart";
import "../../../../reuseable/utils/exceptions/trade_lenda_exception.dart";
import "../../../../reuseable/utils/show_error.dart";
import "../../../../configs/route_config.dart";
import "../../../../reuseable/utils/show_text.dart";
import "../../../../services/api/api_service.dart";
import "../../../../services/firebase/firebase_service.dart";
import "../../login/views/login_screen.dart";
import "../../reset_password/views/reset_password_screen.dart";

final forgotPasswordProvider =
    ChangeNotifierProvider.autoDispose<ForgotPasswordProvider>(
  (ref) => ForgotPasswordProvider(),
);

class ForgotPasswordProvider extends ChangeNotifier {
  final formKey = GlobalKey<FormState>();
  final emailCtrl = TextEditingController();

  bool isSubmitting = false;

  String get _email => emailCtrl.text.trim();

  Future<void> submit() async {
    if (!(formKey.currentState?.validate() ?? false)) return;

    isSubmitting = true;
    notifyListeners();
    showLoading("Sending password reset link");

    try {
      await FirebaseService.instance
          .sendforgotPasswordResetEmail(email: _email);
      unawaited(navigator.pushNamed(LoginScreen.routeName));
      showText("Password reset link sent to mail");
    } on TradeLendaException catch (e) {
      log("ForgotPassword error: ${e.message}");
      showError(e);
    } catch (e, st) {
      log("ForgotPassword unexpected error: $e", stackTrace: st);
      showError(Exception("Unable to send reset link"));
    } finally {
      isSubmitting = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    emailCtrl.dispose();
    super.dispose();
  }
}
