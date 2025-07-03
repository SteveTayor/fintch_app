// billing_overview_state.dart
import 'package:flutter/foundation.dart';
import '../state/bill_model.dart';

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

  bool get canProceed {
    final hasSelectedOption = selectedOption != null || customAmount.isNotEmpty;
    final hasPhoneNumber = phoneNumber.isNotEmpty;
    return hasSelectedOption &&
        hasPhoneNumber &&
        (!needsValidation || isValidated);
  }

  bool get needsValidation {
    return selectedOption?.requiresValidation ?? false;
  }

  bool get shouldShowCustomAmount {
    return selectedOption?.allowCustomAmount ?? false;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is BillingOverviewState &&
        other.phoneNumber == phoneNumber &&
        other.customAmount == customAmount &&
        other.meterNumber == meterNumber &&
        other.smartCardNumber == smartCardNumber &&
        other.selectedOption == selectedOption &&
        other.isValidated == isValidated &&
        other.isProcessing == isProcessing &&
        other.meterHolderName == meterHolderName &&
        other.errorMessage == errorMessage;
  }

  @override
  int get hashCode {
    return Object.hash(
      phoneNumber,
      customAmount,
      meterNumber,
      smartCardNumber,
      selectedOption,
      isValidated,
      isProcessing,
      meterHolderName,
      errorMessage,
    );
  }
}
