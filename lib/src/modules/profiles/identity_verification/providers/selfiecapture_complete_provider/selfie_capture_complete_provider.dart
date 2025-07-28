import "dart:async";

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../configs/route_config.dart";
import "../../../account_type/views/account_type_screen.dart";
import "../../views/components/identity_verified_screen.dart";

final selfieCaptureCompleteProvider = ChangeNotifierProvider(
  (ref) => SelfieCaptureCompleteProvider(),
);

class SelfieCaptureCompleteProvider extends ChangeNotifier {
  void onContinue(BuildContext context) {
    // Navigate to identity verified screen
    Future.delayed(const Duration(milliseconds: 200), () {
      navigator.pushReplacementNamed(AccountTypeScreen.routeName);
    });
  }
}
