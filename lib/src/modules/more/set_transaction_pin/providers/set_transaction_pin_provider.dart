import "dart:async";

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/loading/show_loading.dart";
import "../../../../reuseable/utils/exceptions/trade_lenda_exception.dart";
import "../../../../reuseable/utils/show_error.dart";
import "../../../../reuseable/utils/show_text.dart";
import "../../../../services/api/api_service.dart";
import "../../../dashboard/views/dashboard_screen.dart";

final setTransactionProvider = Provider(
  (ref) => SetTransactionProvider(ref.read(apiServiceProvider)),
);

class SetTransactionProvider {
  final ApiService _service;
  SetTransactionProvider(this._service);

  final newPinCtrl = TextEditingController();
  final confirmNewPinCtrl = TextEditingController();

  String get _newPin => newPinCtrl.text;
  String get _confrimNewPin => confirmNewPinCtrl.text;

  Future<void> onCreateNewPin() async {
    if (_newPin != _confrimNewPin) return showErrorText("Your pins must match");

    try {
      showLoading("Creating your pin");
      var res = await _service.createTransactionPin(_newPin);
      if (res.error) throw TradeLendaException("You already have a pin");
      unawaited(
        navigator.pushNamedAndRemoveUntil(
          DashboardScreen.routeName,
          (_) => false,
        ),
      );
    } catch (e) {
      showError(e);
    }
  }
}
