import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../reuseable/components/loading/show_loading.dart";
import "../../../../reuseable/utils/show_error.dart";
import "../../../../reuseable/utils/show_text.dart";
import "../../../../services/api/api_service.dart";

final offerLetterProvider = ChangeNotifierProvider(
  (ref) => OfferLetterProvider(ref.read(apiServiceProvider)),
);

class OfferLetterProvider extends ChangeNotifier {
  final ApiService _service;
  OfferLetterProvider(this._service);

  bool accepted = false;

  Future<void> onAcceptOffer(String id) async {
    try {
      showLoading("Accepting offer...");
      await _service.acceptLoanOffer(id);
      accepted = true;
      notifyListeners();
      cancelLoading();
      showText("Loan offer accepted successfully");
    } catch (e) {
      showError(e);
    }
  }

  void onDownloadLetter() {}
}
