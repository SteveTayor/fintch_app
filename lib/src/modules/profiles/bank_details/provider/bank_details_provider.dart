import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/loading/show_loading.dart";
import "../../../../reuseable/providers/global_provider.dart";
import "../../../../reuseable/utils/show_error.dart";
import "../../../../reuseable/utils/show_text.dart";
import "../../../../services/api/api_service.dart";
import "../../../../services/api/models/profile/add_bank_details_request.dart";

final bankDetailsProvider = ChangeNotifierProvider(
  (ref) => BankDetailsProvider(
    ref.read(apiServiceProvider),
    ref,
  ),
);

class BankDetailsProvider extends ChangeNotifier {
  final ApiService _service;
  final Ref _ref;
  BankDetailsProvider(this._service, this._ref);

  List<String> bankList = const [
    "First Bank of Nigeria",
    "Ecobank Nigeria",
    "Fidelity Bank",
    "First City Monument Bank",
    "Guaranty Trust Bank",
    "Heritage Bank",
    "Stanbic IBTC Bank",
    "Union Bank of Nigeria",
    "Polaris Bank",
    "Standard Chartered Bank",
    "Keystone Bank",
    "United Bank For Africa",
    "Alat",
    "Providus Bank",
    "Wema Bank",
    "Unity Bank",
    "Zenith Bank",
    "Access Bank",
    "Kuda Bank",
    "Rubies Bank",
    "Diamond Bank",
    "Titan Trust Bank",
    "Paga",
    "Paystack",
    "SunTrust Bank",
    "Globus Bank",
    "Lotus Bank",
  ];

  final formKey = GlobalKey<FormState>();

  String? bankName;
  String? wasLoanTakenBefore;
  String? hasOnlineBanking;

  final bankAccounNameCtrl = TextEditingController();
  final bankAccounNumberCtrl = TextEditingController();
  final loanAmountCtrl = TextEditingController();
  final emailCtrl = TextEditingController();

  void onBankNameChanged(String? value) {
    if (value == null) return;
    bankName = value;
    notifyListeners();
  }

  void onTookLoanBeforeChanged(String? value) {
    if (value == null) return;
    wasLoanTakenBefore = value;
    notifyListeners();
  }

  void onHasOnlineBankingChanged(String? value) {
    if (value == null) return;
    hasOnlineBanking = value;
    notifyListeners();
  }

  Future<void> onSaveAndContinue() async {
    bool isValid = formKey.currentState?.validate() ?? false;
    if (!isValid) return showErrorText("All fields are required");

    try {
      showLoading("Uploading...");
      await _service.addBankDetails(
        body: AddBankDetailsRequest(
          bankName: bankName!,
          bankAccountName: bankAccounNameCtrl.text.trim(),
          bankAccountNumber: bankAccounNameCtrl.text.trim(),
          wasLoanTakenWithinTheLast12Months: wasLoanTakenBefore == "Yes",
          loanAmount:
              wasLoanTakenBefore == "No" ? "0" : loanAmountCtrl.text.trim(),
          hasOnlineBanking: hasOnlineBanking == "Yes",
          email: emailCtrl.text,
        ),
      );
      await _ref.read(globalProvider.notifier).getLoanDetails();
      showText("Bank details added successfully");
      navigator.pop();
    } catch (e) {
      showError(e);
    }
  }
}
