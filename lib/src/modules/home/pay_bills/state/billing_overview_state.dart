import "package:flutter/foundation.dart";

import "payment_options_model.dart";

@immutable
class BillingOverviewState {
  final String phoneNumber;
  final String customAmount;
  final String meterNumber;
  final String smartCardNumber;
  final PaymentOption? selectedOption;
  final bool isValidated;
  final bool isProcessing;
  final String? meterHolderName;
  final String? errorMessage;
  final double walletBalance;

  const BillingOverviewState({
    this.phoneNumber = "",
    this.customAmount = "",
    this.meterNumber = "",
    this.smartCardNumber = "",
    this.selectedOption,
    this.isValidated = false,
    this.isProcessing = false,
    this.meterHolderName,
    this.errorMessage,
    this.walletBalance = 0.0,
  });

  BillingOverviewState copyWith({
    String? phoneNumber,
    String? customAmount,
    String? meterNumber,
    String? smartCardNumber,
    PaymentOption? selectedOption,
    bool? isValidated,
    bool? isProcessing,
    String? meterHolderName,
    String? errorMessage,
    double? walletBalance,
  }) {
    return BillingOverviewState(
      phoneNumber: phoneNumber ?? this.phoneNumber,
      customAmount: customAmount ?? this.customAmount,
      meterNumber: meterNumber ?? this.meterNumber,
      smartCardNumber: smartCardNumber ?? this.smartCardNumber,
      selectedOption: selectedOption ?? this.selectedOption,
      isValidated: isValidated ?? this.isValidated,
      isProcessing: isProcessing ?? this.isProcessing,
      meterHolderName: meterHolderName ?? this.meterHolderName,
      errorMessage: errorMessage ?? this.errorMessage,
      walletBalance: walletBalance ?? this.walletBalance,
    );
  }

  bool get needsValidation => selectedOption?.requiresValidation ?? false;

  bool get shouldShowCustomAmount => selectedOption?.allowCustomAmount ?? false;

  bool get canProceed {
    // final hasSelection = selectedOption != null || customAmount.isNotEmpty;
    final hasSelection = selectedOption != null;
    // Normalize customAmount by removing commas/currency symbols etc.
    double parseAmount(String s) {
      final cleaned = s.replaceAll(RegExp(r'[^\d.]'), '');
      final parsed = double.tryParse(cleaned) ?? 0.0;
      debugPrint(
          '🔍 parseAmount input="$s", cleaned="$cleaned", parsed=$parsed');
      return parsed;
    }

    // final selectedAmount = shouldShowCustomAmount
    //     ? parseAmount(customAmount)
    //     : selectedOption?.amount.toDouble() ?? 0.0;
    final selectedAmount = customAmount.isNotEmpty
        ? parseAmount(customAmount)
        : (selectedOption?.amount.toDouble() ?? 0.0);

    debugPrint('📊 canProceed check: '
        'customAmount="${customAmount}", '
        'selectedOption=${selectedOption?.amount}, '
        'selectedAmount=$selectedAmount, '
        'walletBalance=$walletBalance');
    final isValidAmount = selectedAmount > 0 && selectedAmount <= walletBalance;

    final hasPhone = phoneNumber.isNotEmpty;
    // final isValidAmount =
    //     (double.tryParse(customAmount ?? "0") ?? 0.0) <= walletBalance;
    final result = hasSelection &&
        hasPhone &&
        (!needsValidation || isValidated) &&
        isValidAmount &&
        !isProcessing &&
        errorMessage == null;
    debugPrint('✅ canProceed = $result');

    return result;
  }
}
