import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "../../../../reuseable/utils/show_text.dart";
import "../../../../services/firebase/firebase_service.dart";
import "../../../../configs/route_config.dart";
import "../../../../reuseable/utils/show_error.dart";
import "../../../authentication/login/views/login_screen.dart";

final moreProvider = ChangeNotifierProvider((ref) => MoreProvider(ref));

class MoreProvider extends ChangeNotifier {
  final Ref _ref;
  MoreProvider(this._ref);

  Future<void> logout(BuildContext context) async {
    try {
      await FirebaseService.instance.logout();
      onLogin();
      showText("Signed out");
    } catch (e) {
      showError(e);
    }
  }

  void onLogin() {
    navigator.pushNamed(LoginScreen.routeName);
  }
}
