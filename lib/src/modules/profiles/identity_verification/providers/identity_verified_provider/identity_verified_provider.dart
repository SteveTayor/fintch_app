import "dart:async";

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../configs/route_config.dart";
import "../../../account_type/views/account_type_screen.dart";

final identityVerifiedProvider = ChangeNotifierProvider(
  (ref) => IdentityVerifiedProvider(),
);

class IdentityVerifiedProvider extends ChangeNotifier {
  void onContinue() {
    // Navigate to next screen flow
    unawaited(navigator.pushReplacementNamed(AccountTypeScreen.routeName));
    // For now, just pop back to previous screen
    // navigator.pop();
  }
}
