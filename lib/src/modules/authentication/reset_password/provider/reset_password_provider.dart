import "dart:async";
import "dart:developer";

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/loading/show_loading.dart";
import "../../../../reuseable/utils/exceptions/trade_lenda_exception.dart";
import "../../../../reuseable/utils/show_error.dart";
import "../../../../services/firebase/firebase_service.dart";
import "../../login/views/login_screen.dart";

final resetPasswordProvider =
    ChangeNotifierProvider.autoDispose<ResetPasswordProvider>(
  (ref) => ResetPasswordProvider(),
);

class ResetPasswordProvider extends ChangeNotifier {
  final formKey = GlobalKey<FormState>();
  final passwordCtrl = TextEditingController();
  final confirmPasswordCtrl = TextEditingController();
  bool isSubmitting = false;

  String get _password => passwordCtrl.text.trim();

  Future<void> submit() async {
    if (!(formKey.currentState?.validate() ?? false)) return;

    isSubmitting = true;
    notifyListeners();
    showLoading("Updating password…");

    try {
      await FirebaseService.instance.resetPassword(newPassword: _password);
      
      unawaited(navigator.pushNamed(LoginScreen.routeName));
    } on TradeLendaException catch (e) {
      log("ResetPassword error: ${e.message}");
      showError(e);
    } catch (e, st) {
      log("ResetPassword unexpected: $e", stackTrace: st);
      showError(Exception("Unable to update password"));
    } finally {
      isSubmitting = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    passwordCtrl.dispose();
    confirmPasswordCtrl.dispose();
    super.dispose();
  }
}
