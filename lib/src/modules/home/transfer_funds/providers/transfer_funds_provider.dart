// ignore_for_file: comment_references

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/providers/global_provider.dart";
import "../../../../reuseable/utils/exceptions/trade_lenda_exception.dart";
import "../../../../reuseable/utils/open_bottom_sheet.dart";
import "../../../../reuseable/utils/show_error.dart";
import "../../../../reuseable/utils/show_text.dart";
import "../../../../services/api/api_service.dart";
import "../../../../services/api/models/transfer/get_beneficiary_account_response.dart";
import "../../transfer_summary/views/transfer_summary_screen.dart";
import "../views/bottom_sheets/select_bank_bottom_sheet.dart";
import "../views/bottom_sheets/select_naration.dart";
import "../views/transferfunds_flow/provider/funds_trransfer_flow.dart";

/// Provider for managing transfer funds logic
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

  /// Key to validate the form
  final formKey = GlobalKey<FormState>();

  /// Holds the details of the beneficiary account (if any)
  BeneficiaryAccount? beneficiaryAccount;

  /// Code of the selected bank
  String? bankCode;

  /// Flag to determine if the transfer is within the same bank
  bool transferIsIntra = true;

  /// Flag to determine if the user wants to save the beneficiary
  bool saveBeneficiary = false;

  /// Indicates whether we're currently loading account details
  bool loadingAccountName = false;

  /// Controllers for various input fields
  final accountNumberCtrl = TextEditingController();
  final bankCtrl = TextEditingController();
  final accountNameCtrl = TextEditingController();
  final amountCtrl = TextEditingController();
  final narrationCtrl = TextEditingController();

  /// Returns a list of bank names from the global provider
  List<String> get banks {
    var globalProviderInstance = _ref.read(globalProvider);
    var banksAsyncValue = globalProviderInstance.banks;

    // If the list of banks isn't available, show an error
    if (!banksAsyncValue.hasValue) {
      showError(TradeLendaException("Unable to display banks at the moment"));
      return [];
    }

    // Map the list of bank objects to just their names
    return banksAsyncValue.value!.map((bank) => bank.name).toList();
  }

  /// Predefined list of narration categories
  static const List<String> narrationCategories = [
    "Salary",
    "Miscellaneous",
    "Groceries",
    "Health",
    "Housing",
    "Personal care",
    "Internet",
    "Phone",
    "Gift(s)",
    "Donations",
    "Education",
    "Betting",
    "Rent",
    "Utilities",
    "Food",
    "Transport",
    "Entertainment",
    "Shopping",
    "Investment",
    "Loan Repayment",
    "Tv Subscription",
  ];

  /// Updates the current bank code based on the bank name in [bankCtrl.text]
  void _updateBankCode() {
    var banksValue = _ref.read(globalProvider).banks.value!;
    var bank = banksValue.firstWhere((bank) => bank.name == bankCtrl.text);
    bankCode = bank.code;
  }

  /// Called whenever the bank changes (either typed or selected)
  void onBankChanged(String? bank) {
    // If no bank was provided, do nothing
    if (bank == null) return;

    // Update the bank code based on the new bank
    _updateBankCode();

    // If it's an intra-bank transfer and we already have
    // a 10-digit account number,
    // fetch beneficiary details immediately
    if (transferIsIntra && accountNumberCtrl.text.length == 10) {
      getBeneficiaryDetails();
    }

    // If the user typed 10 digits and we have a bank code,
    // fetch beneficiary details (applies to inter-bank scenario)
    if (accountNumberCtrl.text.length == 10 && bankCode != null) {
      getBeneficiaryDetails();
    }

    notifyListeners();
  }

  /// Opens a bottom sheet to allow the user to select a bank
  Future<void> onBankTapped() async {
    const double height = 700;

    // Show the bottom sheet and wait for a selected bank name
    var bank = await openBottomSheet<String?>(
      rawSheet: SelectBankBottomSheet(height: height, banks: banks),
      height: height,
    );

    // If the user dismissed the bottom sheet without selecting a bank,
    // do nothing
    if (bank == null) return;

    // Set the bank text field to the selected bank
    bankCtrl.text = bank;

    // Trigger onBankChanged with the newly selected bank
    onBankChanged(bank);
  }

  /// Opens a bottom sheet to allow the user to select a narration category
  Future<void> onNarrationTapped() async {
    const double height = 500; // Adjust height as needed
    var selectedNarration = await openBottomSheet<String?>(
      rawSheet: const SelectNarationBottomSheet(
        height: height,
        narrations: narrationCategories,
      ),
    );

    if (selectedNarration != null) {
      narrationCtrl.text = selectedNarration;
      notifyListeners();
    }
  }

  /// Called whenever the account number changes
  void onAccountNumberChanged(String? accountNumber) {
    // If no account number was typed, do nothing
    if (accountNumber == null) return;
    bankCode = null;
    bankCtrl.clear();

    // If it's an intra-bank transfer and the user has typed 10 digits,
    // fetch beneficiary details automatically
    if (transferIsIntra && accountNumber.length == 10) {
      getBeneficiaryDetails();
      return;
    }

    // If it's an inter-bank transfer, the user typed 10 digits,
    // but we don't yet have a bank selected or a bank code,
    // open the bank selection bottom sheet
    if (!transferIsIntra &&
        accountNumber.length == 10 &&
        (bankCode == null || bankCtrl.text.isEmpty)) {
      onBankTapped();
      return;
    }

    // If it's an inter-bank transfer, the user typed 10 digits,
    // and we have a valid bank code, fetch beneficiary details
    if (!transferIsIntra && accountNumber.length == 10 && bankCode != null) {
      getBeneficiaryDetails();
    }
  }

  /// Toggles the "save beneficiary" option
  void onSaveBeneficiary(bool? value) {
    // If the checkbox was somehow null, do nothing
    if (value == null) return;
    saveBeneficiary = value;
    notifyListeners();
  }

  /// Fetches beneficiary details from the API based on current state
  Future<void> getBeneficiaryDetails() async {
    try {
      // Indicate we're loading account details
      _updateAccountNameLoading(true);

      // Make an API call to fetch the beneficiary account details
      var res = await _service.getBeneficiaryAccount(
        accountNumber: accountNumberCtrl.text.trim(),
        bankCode: transferIsIntra ? "" : bankCode!,
        transferType: transferIsIntra ? "intra" : "inter",
      );

      // If the response has no data, throw an exception
      if (res.data == null) {
        throw TradeLendaException("We couldn't find that account");
      }

      // Update the UI fields and state with the fetched account details
      accountNameCtrl.text = res.data!.name;
      beneficiaryAccount = res.data;
      _updateAccountNameLoading(false);
    } catch (e) {
      // If there's an error, show it and reset the loading state
      showError(e);
      _updateAccountNameLoading(false);
    }
  }

  /// Helper method to set [loadingAccountName] and clear the beneficiary
  ///  info if needed
  void _updateAccountNameLoading(bool loading) {
    loadingAccountName = loading;
    if (loading) {
      beneficiaryAccount = null;
      accountNameCtrl.clear();
    }
    notifyListeners();
  }

  /// Called when the user wants to transfer funds
  void onTransfer() {
    // Validate the form fields
    bool isValid = formKey.currentState?.validate() ?? false;

    // If the form is invalid, show an error
    if (!isValid) {
      return showErrorText("All fields are required");
    }

    // If it's an inter-bank transfer but no bank was selected, show an error
    if (!transferIsIntra && bankCtrl.text.isEmpty) {
      return showErrorText("Select your bank");
    }
// If the user wants to save the beneficiary and we have valid details,
    // save it to the flow provider
    if (saveBeneficiary && beneficiaryAccount != null) {
      _ref
          .read(transferFlowProvider.notifier)
          .saveBeneficiary(beneficiaryAccount!);
    }

    // If everything is good, navigate to the transfer summary screen
    navigator.pushNamed(TransferSummaryScreen.routeName);
  }

  @override
  void dispose() {
    // Dispose of all controllers to free up resources
    accountNumberCtrl.dispose();
    bankCtrl.dispose();
    accountNameCtrl.dispose();
    amountCtrl.dispose();
    narrationCtrl.dispose();
    super.dispose();
  }
}
