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

  final formKey = GlobalKey<FormState>();

  List<String> get bankList {
    final global = _ref.read(globalProvider);
    return global.banks.value?.map((b) => b.name).toList() ?? [];
  }

  String? bankName;
  String? bankCode;
  String? wasLoanTakenBefore;
  String? hasOnlineBanking;

  bool loadingAccountName = false;

  final bankAccounNameCtrl = TextEditingController();
  final bankAccounNumberCtrl = TextEditingController();
  final loanAmountCtrl = TextEditingController();
  final emailCtrl = TextEditingController();

  void onBankNameChanged(String? value) {
    if (value == null) return;
    bankName = value;

    // update bank code
    final banks = _ref.read(globalProvider).banks.value;
    if (banks != null) {
      final selected =
          banks.firstWhere((b) => b.name == value, orElse: () => banks.first);
      bankCode = selected.code;
    }

    _maybeFetchBeneficiary();
    notifyListeners();
  }

  void onAccountNumberChanged(String? number) {
    _maybeFetchBeneficiary();
  }

  void _maybeFetchBeneficiary() {
    final accountNumber = bankAccounNumberCtrl.text;
    if (accountNumber.length == 10 && bankCode != null) {
      getBeneficiaryDetails();
    }
  }

  Future<void> getBeneficiaryDetails() async {
    try {
      loadingAccountName = true;
      bankAccounNameCtrl.clear();
      notifyListeners();

      final response = await _service.getBeneficiaryAccount(
        accountNumber: bankAccounNumberCtrl.text.trim(),
        bankCode: bankCode!,
        transferType: "", // assuming interbank
      );

      if (response.data == null) {
        throw Exception("Could not resolve account name");
      }

      showText("Account name fetched successfully");

      bankAccounNameCtrl.text = response.data!.name;
    } catch (e) {
      showError(e);
    } finally {
      loadingAccountName = false;
      notifyListeners();
    }
  }

  void onTookLoanBeforeChanged(String? value) {
    wasLoanTakenBefore = value;
    notifyListeners();
  }

  void onHasOnlineBankingChanged(String? value) {
    hasOnlineBanking = value;
    notifyListeners();
  }

  Future<void> onSaveAndContinue() async {
    final isValid = formKey.currentState?.validate() ?? false;
    if (!isValid) return showErrorText("All fields are required");

    try {
      showLoading("Uploading...");
      await _service.addBankDetails(
        body: AddBankDetailsRequest(
          bankName: bankName!,
          bankAccountName: bankAccounNameCtrl.text.trim(),
          bankAccountNumber: bankAccounNumberCtrl.text.trim(),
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
