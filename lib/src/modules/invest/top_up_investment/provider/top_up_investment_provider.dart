import "dart:async";

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "../../../../reuseable/components/loading/show_loading.dart";
import "../../../../reuseable/providers/global_provider.dart";
import "../../../../reuseable/utils/exceptions/trade_lenda_exception.dart";
import "../../../../reuseable/utils/open_bottom_sheet.dart";
import "../../../../reuseable/utils/show_error.dart";
import "../../../../reuseable/utils/show_text.dart";
import "../../../../services/api/api_service.dart";
import "../../../../services/storage/secure_storage_helper.dart";
import "../../../authentication/biometrci/provider/biometric_service.dart";
import "../../../dashboard/providers/dashboard_provider.dart";
import "../views/components/topUp_investment_bottomsheet.dart";

final topUpInvestmentProvider =
    ChangeNotifierProvider.autoDispose<TopUpInvestmentProvider>(
  (ref) => TopUpInvestmentProvider(ref, ref.read(apiServiceProvider)),
);

class TopUpInvestmentProvider extends ChangeNotifier {
  final Ref _ref;
  final ApiService _service;

  TopUpInvestmentProvider(this._ref, this._service);

  final amountCtrl = TextEditingController();
  final pinCtrl = TextEditingController();

  bool _isAccountExpanded = false;
  String? selectedAccount;
  bool isLoading = false;
  bool showPin = false;
  // Getters
  bool get isAccountExpanded => _isAccountExpanded;

  void toggleShowPin() {
    showPin = !showPin;
    notifyListeners();
  }

  // Methods
  void toggleAccountExpansion() {
    _isAccountExpanded = !_isAccountExpanded;
    notifyListeners();
  }

  /// Handle account selection from dropdown
  void setSelectedAccount(String? account) {
    _isAccountExpanded = false;
    selectedAccount = account;
    notifyListeners();
  }

  String get walletBalanceFormatted {
    final balanceStr =
        _ref.read(globalProvider).walletBalance.value?.accountBalance ?? "0";
    final balance = double.tryParse(balanceStr) ?? 0.0;
    return "₦${balance.toStringAsFixed(2)}";
  }

  double get walletBalance {
    final balanceStr =
        _ref.read(globalProvider).walletBalance.value?.accountBalance ?? "0";
    return double.tryParse(balanceStr) ?? 0.0;
  }

  bool validateAmount() {
    final enteredAmount =
        double.tryParse(amountCtrl.text.replaceAll(",", "")) ?? 0;
    return enteredAmount > 0 && enteredAmount <= walletBalance;
  }

  /// Called by your PIN sheet when PIN length is 4
  void onPinEntered(String? pin) {
    if (pin == null) {
      return showError("PIN must be 4 digits");
    }
    if (pin.length != 4) return;
    pinCtrl.text = pin;
    submitTopUp();
  }

  /// Call when user taps “Confirm” in summary to show PIN sheet or biometric
  Future<void> onProceed() async {
    pinCtrl.clear();
    // Check if biometric is enabled and available
    final biometricService = _ref.read(biometricServiceProvider);
    if (biometricService.isBiometricTransactionEnabled) {
      final isAvailable = await biometricService.isAvailable();
      if (isAvailable) {
        showLoading("Authenticating...");
        final authenticated = await biometricService.authenticate(
          type: BiometricAuthType.transaction,
          cancelButtonText: "Use PIN", // Dynamic button text for transactions
          biometricHint: "Verify to authorize investment",
          biometricRequiredTitle: "Authorize Investment",
          signInTitle: "Authorize Investment",
        );
        cancelLoading();

        if (authenticated) {
          // Proceed with investment if biometric authentication is successful
          // Retrieve stored transaction PIN
          final storedPin =
              await SecureStorageHelper.instance.getTransactionPin();
          if (storedPin == null) {
            showErrorText(
              "No valid transaction PIN found. Please enter PIN manually.",
            );
            unawaited(
              openBottomSheet(
                sheet: const TopUpInvestmentPinBottomSheet(),
                height: 270,
              ),
            );
            return;
          }

          // Set the stored PIN in pinCtrl
          pinCtrl.text = storedPin;

          // Proceed with investment
          await submitTopUp();
          return;
        }
        // If biometric fails or is cancelled, fall back to PIN
        // showText("Biometric authentication failed. Please use PIN.");
      }
    }
    unawaited(
      openBottomSheet(
        sheet: const TopUpInvestmentPinBottomSheet(), // your 4-digit PIN UI
        height: 270,
      ),
    );
  }

  Future<void> submitTopUp() async {
    if (selectedAccount == null || selectedAccount!.isEmpty) {
      showErrorText("Please select an account");
      return;
    }

    final amount = double.tryParse(amountCtrl.text.replaceAll(",", ""));
    if (amount == null || amount <= 0) {
      showErrorText("Enter a valid amount");
      return;
    }

    if (amount > walletBalance) {
      showErrorText("Amount exceeds your wallet balance");
      return;
    }

    // if (!Regex.pin.hasMatch(pinCtrl.text.trim())) {
    //   Helpers.showErrorText("Enter a valid 4-digit PIN");
    //   return;
    // }

    try {
      isLoading = true;
      notifyListeners();

      // await _service.topUpLendaInvestment(
      //   accountNumber: selectedAccount!,
      //   amount: amount.toStringAsFixed(2),
      //   pin: pinCtrl.text.trim(),
      // );

      _ref.read(dashboardProvider).init();
      showText("Investment top-up successful");
      // Navigator.pop(context);
    } catch (e) {
      showErrorText(e.toString());
      throw TradeLendaException(e.toString());
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    amountCtrl.dispose();
    pinCtrl.dispose();
    super.dispose();
  }
}
