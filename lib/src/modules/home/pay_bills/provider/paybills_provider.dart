import "package:flutter_riverpod/flutter_riverpod.dart";

import "../state/bill_model.dart";
import "../state/paybills_state.dart";

final billPaymentProvider =
    StateNotifierProvider<BillPaymentNotifier, BillPaymentState>((ref) {
  return BillPaymentNotifier();
});

class BillPaymentNotifier extends StateNotifier<BillPaymentState> {
  BillPaymentNotifier() : super(const BillPaymentState());

  void selectProvider(BillProvider provider) {
    state = state.copyWith(selectedProvider: provider);
  }

  void selectPaymentOption(PaymentOption option) {
    state = state.copyWith(selectedPaymentOption: option);
  }

  void updatePhoneNumber(String phoneNumber) {
    state = state.copyWith(phoneNumber: phoneNumber);
  }

  void updateMeterNumber(String meterNumber) {
    state = state.copyWith(meterNumber: meterNumber);
  }

  void updateSmartCardNumber(String smartCardNumber) {
    state = state.copyWith(smartCardNumber: smartCardNumber);
  }

  void updateCustomAmount(double amount) {
    state = state.copyWith(customAmount: amount);
  }

  Future<bool> validateMeter() async {
    state = state.copyWith(isProcessing: true);

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    if (state.meterNumber.isEmpty) {
      state = state.copyWith(
        isProcessing: false,
        error: 'Please enter meter number',
      );
      return false;
    }

    state = state.copyWith(isProcessing: false, error: null);
    return true;
  }

  Future<bool> validateSmartCard() async {
    state = state.copyWith(isProcessing: true);

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    if (state.smartCardNumber.isEmpty) {
      state = state.copyWith(
        isProcessing: false,
        error: 'Please enter smart card number',
      );
      return false;
    }

    state = state.copyWith(isProcessing: false, error: null);
    return true;
  }

  Future<Transaction?> processPayment() async {
    state = state.copyWith(isProcessing: true);

    // Simulate payment processing
    await Future.delayed(const Duration(seconds: 3));

    final transaction = Transaction(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      billType: state.selectedProvider!.name,
      amount: state.selectedPaymentOption?.amount ?? state.customAmount,
      currency: 'NGN',
      phoneNumber: state.phoneNumber,
      meterNumber: state.meterNumber.isEmpty ? null : state.meterNumber,
      smartCardNumber:
          state.smartCardNumber.isEmpty ? null : state.smartCardNumber,
      network: state.selectedProvider!.name,
      createdAt: DateTime.now(),
      status: TransactionStatus.successful,
    );

    state = state.copyWith(isProcessing: false);
    return transaction;
  }

  void reset() {
    state = const BillPaymentState();
  }
}
