import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../payment_summary/views/payment_summary_screen.dart";
import "../model/investment_plan_model.dart";
import "../model/selected_investment_state..dart";

final selectedInvestmentProvider =
    StateNotifierProvider<SelectedInvestmentNotifier, SelectedInvestmentState>(
  (ref) => SelectedInvestmentNotifier(),
);

class SelectedInvestmentNotifier
    extends StateNotifier<SelectedInvestmentState> {
  SelectedInvestmentNotifier() : super(SelectedInvestmentState());

  final amountController = TextEditingController();

  void selectPlan(InvestmentPlan plan) {
    state = state.copyWith(plan: plan, errorMessage: null, isValid: false);
  }

  void setAmount(String? value) {
    amountController.text = value!;
    final amount = double.tryParse(value.replaceAll('₦', '').trim());
    if (amount == null) {
      state = state.copyWith(errorMessage: "Invalid amount", isValid: false);
      return;
    }
    if (state.plan != null && state.plan!.amountRange != null) {
      final minAmount = state.plan!.amountRange!.minAmount?.toDouble() ?? 0;
      final maxAmount =
          state.plan!.amountRange!.maxAmount?.toDouble() ?? double.infinity;
      if (amount < minAmount) {
        state = state.copyWith(
          errorMessage:
              "Amount must be at least ₦${minAmount.toStringAsFixed(2)}",
          isValid: false,
        );
      } else if (amount > maxAmount) {
        state = state.copyWith(
          errorMessage:
              "Amount must not exceed ₦${maxAmount.toStringAsFixed(2)}",
          isValid: false,
        );
      } else {
        state =
            state.copyWith(amount: value, errorMessage: null, isValid: true);
      }
    } else {
      state = state.copyWith(amount: value, errorMessage: null, isValid: true);
    }
  }

  void submit(BuildContext context) {
    if (state.isValid) {
      Navigator.pushNamed(context, PaymentSummaryScreen.routeName);
    }
  }

  void reset() {
    amountController.clear();
    state = SelectedInvestmentState();
  }
}
