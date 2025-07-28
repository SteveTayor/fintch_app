import "package:flutter/material.dart";

class RedeemInvestmentState {
  final TextEditingController amountCtrl;
  final TextEditingController pinCtrl;
  final TextEditingController otpCtrl;
  final String? investmentId;
  final bool isLoading;
  final String? errorMessage;

  RedeemInvestmentState({
    required this.amountCtrl,
    required this.pinCtrl,
    required this.otpCtrl,
    this.investmentId,
    this.isLoading = false,
    this.errorMessage,
  });

  RedeemInvestmentState copyWith({
    TextEditingController? amountCtrl,
    TextEditingController? pinCtrl,
    TextEditingController? otpCtrl,
    String? investmentId,
    bool? isLoading,
    String? errorMessage,
  }) {
    return RedeemInvestmentState(
      amountCtrl: amountCtrl ?? this.amountCtrl,
      pinCtrl: pinCtrl ?? this.pinCtrl,
      otpCtrl: otpCtrl ?? this.otpCtrl,
      investmentId: investmentId ?? this.investmentId,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
