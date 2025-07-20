import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/prefs/user_prefs.dart";
import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/loading/show_loading.dart";
import "../../../../reuseable/providers/global_provider.dart";
import "../../../../reuseable/utils/show_error.dart";
import "../../../../reuseable/utils/show_text.dart";
import "../../../../services/firebase/firebase_service.dart";
import "../../../../services/storage/key_value_storage.dart";
import "../../../../services/storage/secure_storage_helper.dart";
import "../../../authentication/login/views/login_screen.dart";
import "../../../dashboard/providers/dashboard_provider.dart";
import "../../../home/home/providers/home_provider.dart";

final moreProvider = ChangeNotifierProvider((ref) => MoreProvider(ref));

class MoreProvider extends ChangeNotifier {
  final Ref _ref;
  MoreProvider(this._ref);

  Future<void> inactivityLogout() async {
    try {
      await FirebaseService.instance.logout();
      _ref.read(dashboardProvider).reset();
      onLogin();
    } catch (e) {
      showError(e);
    }
  }

  Future<void> performLogout() async {
    try {
      showLoading('Signing out...');

      // Sign out from Firebase
      await FirebaseService.instance.logout();

      // Clear only biometric data, but not remembered email
      await SecureStorageHelper.instance.clearBiometricData();

      // Reset states
      _ref.invalidate(globalProvider);
      _ref.invalidate(homeProvider);

      cancelLoading();
      onLogin();
    } catch (e) {
      cancelLoading();
      showError(e);
    }
  }

  // Future<void> logout(BuildContext context) async {
  //   try {
  //     await FirebaseService.instance.logout();
  //     onLogin();
  //     showText("Signed out");
  //   } catch (e) {
  //     showError(e);
  //   }
  // }

  void onLogin() {
    _ref.read(dashboardProvider).reset();
    navigator.pushNamedAndRemoveUntil(LoginScreen.routeName, (route) => false);
  }
}
