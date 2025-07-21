import "package:flutter/material.dart";

@immutable
class TopUpInvestmentState {
  final TextEditingController amountCtrl;
  final TextEditingController pinCtrl;
  final bool isAccountExpanded;
  final String? selectedAccount;
  final String? investmentId;
  final bool isLoading;
  final bool showPin;
  final String? errorMessage;

  const TopUpInvestmentState({
    required this.amountCtrl,
    required this.pinCtrl,
    this.isAccountExpanded = false,
    this.investmentId,
    this.selectedAccount,
    this.isLoading = false,
    this.showPin = false,
    this.errorMessage,
  });

  TopUpInvestmentState copyWith({
    TextEditingController? amountCtrl,
    TextEditingController? pinCtrl,
    bool? isAccountExpanded,
    String? selectedAccount,
    bool? isLoading,
    bool? showPin,
    String? investmentId,
    String? errorMessage,
  }) {
    return TopUpInvestmentState(
      amountCtrl: amountCtrl ?? this.amountCtrl,
      pinCtrl: pinCtrl ?? this.pinCtrl,
      isAccountExpanded: isAccountExpanded ?? this.isAccountExpanded,
      selectedAccount: selectedAccount ?? this.selectedAccount,
      isLoading: isLoading ?? this.isLoading,
      showPin: showPin ?? this.showPin,
      investmentId: investmentId ?? this.investmentId,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
