import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/providers/global_provider.dart";
import "../../../../reuseable/utils/exceptions/trade_lenda_exception.dart";
import "../../../../reuseable/utils/show_error.dart";
import "../../../../reuseable/utils/show_text.dart";
import "../../../../services/api/api_service.dart";
import "../../../../services/api/models/get_beneficiary_account_response.dart";
import "../../transfer_summary/views/transfer_summary_screen.dart";

final transferFundsProvider = ChangeNotifierProvider(
  (ref) => TransferFundsProvider(
    ref,
    ref.read(apiServiceProvider),
  ),
);

class TransferFundsProvider extends ChangeNotifier {
  final Ref _ref;
  final ApiService _service;
  TransferFundsProvider(this._ref, this._service);

  final formKey = GlobalKey<FormState>();

  BeneficiaryAccount? beneficiaryAccount;

  String? bank;
  String? _bankCode;

  bool transferIsIntra = true;
  bool saveBeneficiary = false;
  bool loadingAccountName = false;

  final accountNumberCtrl = TextEditingController();
  final accountNameCtrl = TextEditingController();
  final amountCtrl = TextEditingController();
  final narrationCtrl = TextEditingController();

  List<String> get banks {
    var gloabalProvider = _ref.read(globalProvider);
    var banks = gloabalProvider.banks;
    if (!banks.hasValue) {
      showError(TradeLendaException("Unable to display banks at the moment"));
      return [];
    }
    return banks.value!.map((bank) => bank.name).toList();
  }

  void _updateBankCode() {
    var banks = _ref.read(globalProvider).banks.value!;
    var bank = banks.firstWhere((bank) => bank.name == this.bank);
    _bankCode = bank.code;
  }

  void onBankChanged(String? bank) {
    if (bank == null) return;
    this.bank = bank;
    _updateBankCode();
    if (transferIsIntra && accountNumberCtrl.text.length == 10) {
      getBeneficiaryDetails();
    }
    if (accountNumberCtrl.text.length == 10 && _bankCode != null) {
      getBeneficiaryDetails();
    }
    notifyListeners();
  }

  void onAccountNumberChanged(String? accountNumber) {
    if (accountNumber == null) return;
    if (transferIsIntra && accountNumber.length == 10) {
      getBeneficiaryDetails();
    }
    if (!transferIsIntra && accountNumber.length == 10 && _bankCode != null) {
      getBeneficiaryDetails();
    }
  }

  void onSaveBeneficiary(bool? value) {
    if (value == null) return;
    saveBeneficiary = value;
    notifyListeners();
  }

  Future<void> getBeneficiaryDetails() async {
    try {
      _updateAccountNameLoading(true);
      var res = await _service.getBeneficiaryAccount(
        accountNumber: accountNumberCtrl.text.trim(),
        bankCode: transferIsIntra ? "" : _bankCode!,
        transferType: transferIsIntra ? "intra" : "inter",
      );
      if (res.data == null) {
        throw TradeLendaException("We couldn't find that account");
      }
      accountNameCtrl.text = res.data!.name;
      beneficiaryAccount = res.data;
      _updateAccountNameLoading(false);
    } catch (e) {
      showError(e);
      _updateAccountNameLoading(false);
    }
  }

  void _updateAccountNameLoading(bool loading) {
    loadingAccountName = loading;
    if (loading) {
      beneficiaryAccount = null;
      accountNameCtrl.clear();
    }
    notifyListeners();
  }

  

  void onTransfer() {
    bool isValid = formKey.currentState?.validate() ?? false;
    if (!isValid) return showErrorText("All fields are required");

    if (!transferIsIntra && bank == null) {
      return showErrorText("Select your bank");
    }

    navigator.pushNamed(TransferSummaryScreen.routeName);
  }
}
