import "dart:async";

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/loading/show_loading.dart";
import "../../../../reuseable/utils/exceptions/trade_lenda_exception.dart";
import "../../../../reuseable/utils/show_error.dart";
import "../../../../services/api/api_service.dart";
import "../../../../services/api/models/bvn/bvn_response.dart";
import "../../identity_verification/views/identity_verification_screen.dart";

final bvnValidationProvider = Provider(
  (ref) => BvnValidationProvider(ref.read(apiServiceProvider)),
);

class BvnValidationProvider {
  final ApiService _service;
  BvnValidationProvider(this._service);

  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final bvnCtrl = TextEditingController();

  BvnData? bvnDetails;

  bool _hasValidated = false;

  void onChanged(String? bvn) {
    if (bvn == null) return;
    if (bvn.length == 11) {
      FocusManager.instance.primaryFocus?.unfocus();
      onValidate();
    }
  }

  void _moveToProfileScreen() {
    unawaited(navigator.pushNamed(PhotoCaptureScreen.routeName));
  }

  Future<void> onValidate() async {
    bool isValid = formKey.currentState?.validate() ?? false;
    if (!isValid) return;

    if (_hasValidated) return _moveToProfileScreen();

    try {
      showLoading("Validating");
      var res = await _service.validateBvn(bvnCtrl.text.trim());
      if (res.error) throw TradeLendaException(res.message!);
      bvnDetails = res.validBvnResult!;
      _moveToProfileScreen();

      _hasValidated = true;
    } catch (e) {
      final errorMessage = e.toString().toLowerCase();
      if (errorMessage.contains("bvn not found")) {
        showError("BVN not found");
      } else {
        showError(e);
      }
    }
  }

  void clear() {
    bvnCtrl.clear();
  }
}
