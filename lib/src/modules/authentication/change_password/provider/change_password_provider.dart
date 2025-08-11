import "dart:developer";

import "package:firebase_auth/firebase_auth.dart";
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import "../../../../configs/route_config.dart";
import '../../../../reuseable/components/loading/show_loading.dart';
import '../../../../reuseable/utils/exceptions/trade_lenda_exception.dart';
import '../../../../reuseable/utils/show_error.dart';
import "../../../../reuseable/utils/show_text.dart";
import '../../../../services/api/api_service.dart';
import "../../../../services/firebase/firebase_service.dart";
import "../../../../services/storage/secure_storage_helper.dart";

final changePasswordProvider = ChangeNotifierProvider.autoDispose(
  (ref) => ChangePasswordProvider(ref.read(apiServiceProvider)),
);

class ChangePasswordProvider extends ChangeNotifier {
  final ApiService _service;

  ChangePasswordProvider(this._service) {
    currentPasswordCtrl.addListener(_onTextChanged);
    newPasswordCtrl.addListener(_onTextChanged);
    confirmPasswordCtrl.addListener(_onTextChanged);
  }

  final formKey = GlobalKey<FormState>();

  final currentPasswordCtrl = TextEditingController();
  final newPasswordCtrl = TextEditingController();
  final confirmPasswordCtrl = TextEditingController();

  bool get isEnabled {
    return currentPasswordCtrl.text.isNotEmpty &&
        newPasswordCtrl.text.isNotEmpty &&
        confirmPasswordCtrl.text.isNotEmpty &&
        newPasswordCtrl.text == confirmPasswordCtrl.text;
  }

  void _onTextChanged() {
    notifyListeners();
  }

  Future<void> onChangePassword(BuildContext context) async {
    if (!(formKey.currentState?.validate() ?? false)) return;

    if (newPasswordCtrl.text != confirmPasswordCtrl.text) {
      showError("Passwords do not match");
      return;
    }

    try {
      showLoading("Changing password...");
      // final res = await _service.changePassword(
      //   ChangePasswordRequest(
      //     oldPassword: currentPasswordCtrl.text.trim(),
      //     newPassword: newPasswordCtrl.text.trim(),
      //   ),
      // );

      final user = FirebaseService.instance.auth.currentUser;
      if (user == null || user.email == null) {
        throw TradeLendaException("No authenticated user found");
      }

      // Re-authenticate the user
      final credential = EmailAuthProvider.credential(
        email: user.email!,
        password: currentPasswordCtrl.text.trim(),
      );
      await user.reauthenticateWithCredential(credential);

      // Update the password
      await FirebaseService.instance
          .resetPassword(newPassword: newPasswordCtrl.text.trim());

      // Update stored credentials for biometric authentication
      try {
        final storedEmail =
            await SecureStorageHelper.instance.getBiometricEmail();
        if (storedEmail != null && storedEmail != user.email!) {
          // Switching account: clear old credentials
          await SecureStorageHelper.instance.clearBiometricData();
        }
        // Store new credentials
        await SecureStorageHelper.instance.storeUserCredentials(
          email: user.email!,
          password: newPasswordCtrl.text.trim(),
          displayName: user.displayName,
        );
      } catch (e) {
        log("Failed to update biometric credentials: $e");
        // Don't block the flow; biometric update is non-critical
      }

      cancelLoading();
      showText("Password successfully changed!");
      navigator.pop(); // Or show success dialog/snack
    } on FirebaseAuthException catch (e) {
      cancelLoading();
      if (e.code == "wrong-password" ||
          e.message?.contains("The password is invalid") == true) {
        showError("Current password is invalid");
      } else {
        showError(e.message ?? "An unexpected error occurred");
      }
    } catch (e) {
      cancelLoading();
      showError(e);
    }
  }

  @override
  void dispose() {
    currentPasswordCtrl.removeListener(_onTextChanged);
    newPasswordCtrl.removeListener(_onTextChanged);
    confirmPasswordCtrl.removeListener(_onTextChanged);
    currentPasswordCtrl.dispose();
    newPasswordCtrl.dispose();
    confirmPasswordCtrl.dispose();
    super.dispose();
  }
}
