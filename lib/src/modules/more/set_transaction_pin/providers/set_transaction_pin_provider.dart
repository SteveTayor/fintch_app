import "dart:async";

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/loading/show_loading.dart";
import "../../../../reuseable/utils/exceptions/trade_lenda_exception.dart";
import "../../../../reuseable/utils/show_error.dart";
import "../../../../reuseable/utils/show_text.dart";
import "../../../../reuseable/utils/wait.dart";
import "../../../../services/api/api_service.dart";
import "../../../dashboard/views/dashboard_screen.dart";
import "../../../home/home/providers/home_provider.dart";

final setTransactionProvider = Provider(
  (ref) => SetTransactionProvider(ref.read(apiServiceProvider), ref),
);

class SetTransactionProvider {
  final ApiService _service;
  final Ref _ref;
  SetTransactionProvider(this._service, this._ref);

  final newPinCtrl = TextEditingController();
  final confirmNewPinCtrl = TextEditingController();

  String get _newPin => newPinCtrl.text;
  String get _confrimNewPin => confirmNewPinCtrl.text;

  Future<void> onCreateNewPin() async {
    if (_newPin.isEmpty) return showErrorText("Input your pin first");
    if (_confrimNewPin.isEmpty) return showErrorText("Input your pin again");
    if (_newPin.length != 4 && _confrimNewPin.length != 4) {
      return showErrorText("Your pin must a 4 digits");
    }
    if (_newPin != _confrimNewPin) return showErrorText("Your pins must match");

    try {
      showLoading("Creating your pin");
      var res = await _service.createTransactionPin(_newPin);
      if (res.error) throw TradeLendaException("You already have a pin");
      showLoading("Creating your wallet");
      await _service.createWallet();
      await wait(350);
      var walletRes = await _service.getWallet();
      if (walletRes.error) {
        throw TradeLendaException("Wallet creation failed. "
            "Please contact support@tradelenda.com for assistance.");
      }
      var _ = _ref.refresh(homeProvider);
      await wait(350);
      _ref.read(homeProvider).wallet = walletRes;
      unawaited(
        navigator.pushNamed(DashboardScreen.routeName),
      );
      // unawaited(
      //   navigator.pushNamedAndRemoveUntil(
      //     DashboardScreen.routeName,
      //     (_) => false,
      //   ),
      // );
    } catch (e) {
      showError(e);
    }
  }
}
