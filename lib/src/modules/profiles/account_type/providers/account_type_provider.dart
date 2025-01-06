import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/route_config.dart";
import "../../bvn_validation/views/bvn_validation_screen.dart";

final accountTypeProvider =
    ChangeNotifierProvider((ref) => AccountTypeProvider());

class AccountTypeProvider extends ChangeNotifier {
  String? accountType;

  void onAccountTypeChanged(String? value) {
    if (value == null) return;
    accountType = value;
  }

  void onSaveAndContinue() {
    navigator.pushNamed(BvnValidationScreen.routeName);
  }

  void clear() {
    accountType = null;
  }
}
