import 'package:flutter/foundation.dart';
import '../state/bill_model.dart';
import '../state/payment_options_model.dart';

@immutable
class BillingSummaryState {
  final BillProvider? provider;
  final String? phoneNumber;
  final double? amount;
  final String? meterNumber;
  final String? smartCardNumber;
  final PaymentOption? selectedOption;
  final bool isProcessing;

  const BillingSummaryState({
    this.provider,
    this.phoneNumber,
    this.amount,
    this.meterNumber,
    this.smartCardNumber,
    this.selectedOption,
    this.isProcessing = false,
  });

  BillingSummaryState copyWith({
    BillProvider? provider,
    String? phoneNumber,
    double? amount,
    String? meterNumber,
    String? smartCardNumber,
    PaymentOption? selectedOption,
    bool? isProcessing,
  }) {
    return BillingSummaryState(
      provider: provider ?? this.provider,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      amount: amount ?? this.amount,
      meterNumber: meterNumber ?? this.meterNumber,
      smartCardNumber: smartCardNumber ?? this.smartCardNumber,
      selectedOption: selectedOption ?? this.selectedOption,
      isProcessing: isProcessing ?? this.isProcessing,
    );
  }
}
