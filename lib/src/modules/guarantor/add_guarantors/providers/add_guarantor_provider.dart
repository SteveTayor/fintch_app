import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/loading/show_loading.dart";
import "../../../../reuseable/providers/global_provider.dart";
import "../../../../reuseable/utils/show_error.dart";
import "../../../../reuseable/utils/show_text.dart";
import "../../../../services/api/api_service.dart";
import "../../../../services/api/models/loan/create_guarantor_request.dart";

final addGuarantorProvider = ChangeNotifierProvider(
  (ref) => AddGuarantorProvider(ref.read(apiServiceProvider), ref),
);

class AddGuarantorProvider extends ChangeNotifier {
  final ApiService _service;
  final Ref _ref;
  AddGuarantorProvider(this._service, this._ref);

  final formKey = GlobalKey<FormState>();

  final firstNameCtrl = TextEditingController();
  final lastNameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();

  String? title;

  void onTitleChanged(String? value) {
    if (value == null) return;
    title = value;
    notifyListeners();
  }

  Future<void> onSave() async {
    bool isValid = formKey.currentState?.validate() ?? false;
    if (!isValid) return;

    try {
      showLoading("Saving...");
      final userTypedNumber =
          phoneCtrl.text.trim().replaceAll(RegExp(r"\s+|-"), "");
      final fullPhone = "+234$userTypedNumber";

      await _service.createGuarantors(
        CreateGuarantorRequest(
          title: title!,
          firstName: firstNameCtrl.text.trim(),
          lastName: lastNameCtrl.text.trim(),
          email: emailCtrl.text.trim(),
          phoneNumber: fullPhone,
        ),
      );
      await _ref.read(globalProvider.notifier).getGuarantors();
      showText(
        "you can start requesting for loans once at least one guarantor "
        "approves your invite",
        3000,
      );
      navigator.pop();
    } catch (e) {
      showError(e);
    }
  }
}
