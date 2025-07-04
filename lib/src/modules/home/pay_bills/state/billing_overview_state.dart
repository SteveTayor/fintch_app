import 'package:flutter/foundation.dart';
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

  const BillingOverviewState({
    this.phoneNumber = '',
    this.customAmount = '',
    this.meterNumber = '',
    this.smartCardNumber = '',
    this.selectedOption,
    this.isValidated = false,
    this.isProcessing = false,
    this.meterHolderName,
    this.errorMessage,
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
    );
  }

  bool get needsValidation => selectedOption?.requiresValidation ?? false;

  bool get shouldShowCustomAmount => selectedOption?.allowCustomAmount ?? false;

  bool get canProceed {
    final hasSelection = selectedOption != null || customAmount.isNotEmpty;
    final hasPhone = phoneNumber.isNotEmpty;
    return hasSelection && hasPhone && (!needsValidation || isValidated);
  }
}
