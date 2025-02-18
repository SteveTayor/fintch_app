import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../reuseable/providers/global_provider.dart";
import "../../../../reuseable/utils/show_error.dart";
import "../../../../services/api/api_service.dart";

final addDocumentsProvider = ChangeNotifierProvider(
  (ref) => AddDocumentsProvider(
    ref.read(apiServiceProvider),
    ref,
  ),
);

class AddDocumentsProvider extends ChangeNotifier {
  final ApiService _service;
  final Ref _ref;
  AddDocumentsProvider(this._service, this._ref);

  String? idType;
  void onIdTypeChanged(String? value) {
    if (value == null) return;
    idType = value;
    notifyListeners();
  }

  void onSubmit(){
    try {
      _service.getWallet();
      _ref.read(globalProvider.notifier).getLoanDetails();
    } catch (e) {
      showError(e);
    }
  }
}
