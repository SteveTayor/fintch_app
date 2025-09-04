import "dart:developer";

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../reuseable/providers/global_provider.dart";
import "../../../../reuseable/utils/show_text.dart";
import "../../../../services/api/api_service.dart";
import "../../../../services/api/models/bills/meter/validate_meternumber_request.dart";
import "../../home/providers/home_provider.dart";
import "../provider/paybills_provider.dart";
import "../state/bill_model.dart";
import "../state/billing_overview_state.dart";
import "../state/payment_options_model.dart";
import "../views/components/billing_summary_screen.dart";

final billingOverviewProvider = StateNotifierProvider.autoDispose
    .family<BillingOverviewNotifier, BillingOverviewState, String>(
  (ref, providerId) =>
      BillingOverviewNotifier(ref.watch(apiServiceProvider), providerId, ref),
);

class BillingOverviewNotifier extends StateNotifier<BillingOverviewState> {
  final Ref _ref;
  final ApiService _apiService;
  final String _providerId;
  late TextEditingController _amountController;

  BillingOverviewNotifier(this._apiService, this._providerId, this._ref)
      : super(const BillingOverviewState()) {
    _amountController = TextEditingController();
    _amountController.addListener(_onControllerChanged);
    Future.microtask(() {
      final state = _ref.read(homeProvider);
      final currentBalance =
          double.parse(state.wallet?.data?.wallet.availableBalance ?? "0");
      log('Users current balance:: ${currentBalance}');
      this.state = this.state.copyWith(walletBalance: currentBalance);
    });
  }

  // void _onControllerChanged() {
  //   if (_amountController.text != state.customAmount) {
  //     state = state.copyWith(customAmount: _amountController.text);
  //   }
  // }
  void _onControllerChanged() {
    final text = _amountController.text;
    if (text != state.customAmount) {
      debugPrint('✏️ _onControllerChanged: '
          'controller="$text", state.customAmount="${state.customAmount}"');
      state = state.copyWith(customAmount: text);
    }
  }

  @override
  void dispose() {
    _amountController.removeListener(_onControllerChanged);
    _amountController.dispose();
    super.dispose();
  }

  // State update methods
  void onPhoneNumberChanged(String? value) {
    if (value != null) {
      state = state.copyWith(phoneNumber: value);
    }
  }

  void onCustomAmountChanged(String value) {
    debugPrint('🔄 onCustomAmountChanged: value="$value"');
    _amountController.text = value;
    state = state.copyWith(customAmount: value);
  }

  void onMeterNumberChanged(String value) {
    state = state.copyWith(
      meterNumber: value,
      isValidated: false,
    );
  }

  void onSmartCardNumberChanged(String value) {
    state = state.copyWith(
      smartCardNumber: value,
      isValidated: false,
    );
  }

  void onPaymentOptionSelected(PaymentOption option) {
    debugPrint('🛒 onPaymentOptionSelected: option.amount=${option.amount}');
    state = state.copyWith(
      selectedOption: option,
      isValidated: false,
    );
    if (option.amount > 0) {
      _amountController.text = option.amount.toString();
    }
  }

  // Direct state update methods
  void updatePhoneNumber(String phoneNumber) {
    state = state.copyWith(phoneNumber: phoneNumber);
  }

  void updateCustomAmount(String amount) {
    debugPrint('🔄 updateCustomAmount: amount="$amount"');
    _amountController.text = amount;
    state = state.copyWith(customAmount: amount);
  }

  void updateMeterNumber(String meterNumber) {
    state = state.copyWith(
      meterNumber: meterNumber,
      isValidated: false,
    );
  }

  void updateSmartCardNumber(String smartCardNumber) {
    state = state.copyWith(
      smartCardNumber: smartCardNumber,
      isValidated: false,
    );
  }

  void selectPaymentOption(PaymentOption option) {
    state = state.copyWith(
      selectedOption: option,
      isValidated: false,
    );
    if (option.amount > 0) {
      _amountController.text = option.amount.toString();
    }
  }

  // Validation methods
  Future<void> onValidateMeter() async {
    if (state.meterNumber.isEmpty) {
      showErrorText("Please enter meter number");
      return;
    }

    state = state.copyWith(isProcessing: true);

    try {
      final request = ValidateMeterNumberRequest(
        version: "5",
        command: "lookupAccount",
        accountId: state.meterNumber,
        productId: state.selectedOption?.id != null
            ? int.tryParse(state.selectedOption!.id)
            : null,
      );
      final response = await _apiService.validateMeterNumber(request);

      if (response.error == true) {
        showErrorText(response.message ?? "Validation failed");
        state = state.copyWith(
          isProcessing: false,
          errorMessage: response.message,
        );
      } else {
        state = state.copyWith(
          isProcessing: false,
          isValidated: true,
          meterHolderName: response.data?.result?.customerName ?? "Unknown",
        );
        // 👇 ADD DEBUG LOGS HERE
        print('canProceed: ${state.canProceed}');
        print('selectedOption: ${state.selectedOption}');
        print('customAmount: ${state.customAmount}');
        print('walletBalance: ${state.walletBalance}');
        print('isValidated: ${state.isValidated}');
        print('needsValidation: ${state.needsValidation}');
        print('phoneNumber: ${state.phoneNumber}');
        print('isProcessing: ${state.isProcessing}');
        print('errorMessage: ${state.errorMessage}');
        showText("Validation successful");
      }
    } catch (e) {
      state = state.copyWith(
        isProcessing: false,
        errorMessage: e.toString(),
      );
      showErrorText("An error occurred during validation");
    }
  }

  Future<void> onValidateSmartCard() async {
    if (state.smartCardNumber.isEmpty) {
      showErrorText("Please enter smart card number");
      return;
    }

    state = state.copyWith(isProcessing: true);

    try {
      final request = ValidateMeterNumberRequest(
        version: "5",
        command: "lookupAccount",
        accountId: state.smartCardNumber,
        productId: state.selectedOption?.id != null
            ? int.tryParse(state.selectedOption!.id)
            : null,
      );
      final response = await _apiService.validateMeterNumber(request);

      if (response.error == true) {
        showErrorText(response.message ?? "Validation failed");
        state = state.copyWith(
          isProcessing: false,
          errorMessage: response.message,
        );
      } else {
        state = state.copyWith(
          isProcessing: false,
          isValidated: true,
          meterHolderName: response.data?.result?.customerName ?? "Unknown",
        );
        showText("Validation successful");
      }
    } catch (e) {
      state = state.copyWith(
        isProcessing: false,
        errorMessage: e.toString(),
      );
      showErrorText("An error occurred during validation");
    }
  }

  // Navigation and UI helper methods
  void onNextPressed(BuildContext context, BillProvider provider) {
    if (!state.canProceed) {
      return;
    }
    double parseAmount(String s) {
      final cleaned = s.replaceAll(RegExp(r'[^\d.]'), '');
      return double.tryParse(cleaned) ?? 0.0;
    }

    // final amount = state.shouldShowCustomAmount
    //     ? parseAmount(state.customAmount)
    //     : (state.selectedOption?.amount.toDouble() ?? 0.0);
    final amount = state.customAmount.isNotEmpty
        ? parseAmount(state.customAmount)
        : (state.selectedOption?.amount.toDouble() ?? 0.0);

    debugPrint("➡️ Navigating with amount=$amount, "
        "customAmount=${state.customAmount}, "
        "selectedOption=${state.selectedOption?.amount}");
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => BillingSummaryScreen(
          provider: provider,
          selectedOption: state.selectedOption,
          phoneNumber: "+234${state.phoneNumber}",
          customAmount: amount,
          meterNumber: state.meterNumber,
          smartCardNumber: state.smartCardNumber,
        ),
      ),
    );
  }

  String getTitleText(BillType billType) {
    switch (billType) {
      case BillType.cableTV:
        return "Select bouquet option";
      case BillType.electricity:
        return "Select amount option";
      default:
        return "Select amount option";
    }
  }

  String getPhoneNumberLabel(BillType billType) {
    switch (billType) {
      case BillType.electricity:
        return "Mobile number *";
      case BillType.cableTV:
        return "Mobile number *";
      default:
        return "Mobile number *";
    }
  }

  bool shouldShowCustomAmount(BillType billType) {
    return billType == BillType.airtime || billType == BillType.data;
  }

  String getValidationButtonText(BillType billType) {
    switch (billType) {
      case BillType.electricity:
        return "Validate Meter";
      case BillType.cableTV:
        return "Validate Smart Card";
      default:
        return "Validate";
    }
  }

  String getSecondaryFieldLabel(BillType billType) {
    switch (billType) {
      case BillType.electricity:
        return "Meter Number *";
      case BillType.cableTV:
        return "Smart Card Number *";
      default:
        return "";
    }
  }

  String getSecondaryFieldHint(BillType billType) {
    switch (billType) {
      case BillType.electricity:
        return "Enter meter number";
      case BillType.cableTV:
        return "Enter smart card number";
      default:
        return "";
    }
  }

  bool needsValidation(BillType billType) {
    return billType == BillType.electricity || billType == BillType.cableTV;
  }

  void clearState() {
    state = const BillingOverviewState();
    _amountController.text = "";
  }

  TextEditingController get amountCtrl => _amountController;

  Future<void> retryPaymentOptions(BillProvider provider) async {
    _ref.read(payBillsNotifierProvider.notifier).selectProvider(provider);
  }

  void updateWalletBalance(double newBalance) {
    state = state.copyWith(walletBalance: newBalance);
  }
}
