import "bill_model.dart";

class BillPaymentState {
  final BillProvider? selectedProvider;
  final PaymentOption? selectedPaymentOption;
  final String phoneNumber;
  final String meterNumber;
  final String smartCardNumber;
  final double customAmount;
  final bool isProcessing;
  final String? error;

  const BillPaymentState({
    this.selectedProvider,
    this.selectedPaymentOption,
    this.phoneNumber = '',
    this.meterNumber = '',
    this.smartCardNumber = '',
    this.customAmount = 0,
    this.isProcessing = false,
    this.error,
  });

  BillPaymentState copyWith({
    BillProvider? selectedProvider,
    PaymentOption? selectedPaymentOption,
    String? phoneNumber,
    String? meterNumber,
    String? smartCardNumber,
    double? customAmount,
    bool? isProcessing,
    String? error,
  }) {
    return BillPaymentState(
      selectedProvider: selectedProvider ?? this.selectedProvider,
      selectedPaymentOption:
          selectedPaymentOption ?? this.selectedPaymentOption,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      meterNumber: meterNumber ?? this.meterNumber,
      smartCardNumber: smartCardNumber ?? this.smartCardNumber,
      customAmount: customAmount ?? this.customAmount,
      isProcessing: isProcessing ?? this.isProcessing,
      error: error ?? this.error,
    );
  }
}
