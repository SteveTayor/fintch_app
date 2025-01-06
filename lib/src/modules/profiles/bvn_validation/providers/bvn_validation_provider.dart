import "dart:async";

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/loading/show_loading.dart";
import "../../../../reuseable/utils/show_error.dart";
import "../../../../services/api/api_service.dart";
import "../../../../services/api/models/bvn/bvn_response.dart";
import "../../personal_info/views/personal_info_screen.dart";

final bvnValidationProvider = Provider(
  (ref) => BvnValidationProvider(ref.read(apiServiceProvider)),
);

class BvnValidationProvider {
  final ApiService _service;
  BvnValidationProvider(this._service);

  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final bvnCtrl = TextEditingController();

  late BvnData bvnDetails;

  void onChanged(String? bvn) {
    if (bvn == null) return;
    if (bvn.length == 11) onValidate();
  }

  Future<void> onValidate() async {
    bool isValid = formKey.currentState?.validate() ?? false;
    if (!isValid) return;

    try {
      showLoading("Validating");
      var res = await _service.validateBvn(bvnCtrl.text.trim());
      bvnDetails = res.validBvnResult;
      unawaited(navigator.pushNamed(PersonalInfoScreen.routeName));
    } catch (e) {
      showError(e);
    }
  }

  void clear() {
    bvnCtrl.clear();
  }
}
