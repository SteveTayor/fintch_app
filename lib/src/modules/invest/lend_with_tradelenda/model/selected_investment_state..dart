import "package:flutter_riverpod/flutter_riverpod.dart";
import "../model/investment_plan_model.dart";

class SelectedInvestmentState {
  final InvestmentPlan? plan;
  final String? amount;
  final String? errorMessage;
  final bool isValid;

  SelectedInvestmentState({
    this.plan,
    this.amount,
    this.errorMessage,
    this.isValid = false,
  });

  SelectedInvestmentState copyWith({
    InvestmentPlan? plan,
    String? amount,
    String? errorMessage,
    bool? isValid,
  }) {
    return SelectedInvestmentState(
      plan: plan ?? this.plan,
      amount: amount ?? this.amount,
      errorMessage: errorMessage ?? this.errorMessage,
      isValid: isValid ?? this.isValid,
    );
  }
}
