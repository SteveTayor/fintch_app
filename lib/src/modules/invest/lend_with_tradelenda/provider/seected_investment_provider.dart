import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/utils/extensions/num_extension.dart";
import "../../payment_summary/views/payment_summary_screen.dart";
import "../lend_with_tradelenda/views/invest_payment_screen.dart";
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
    if (value == null) {
      state =
          state.copyWith(errorMessage: "Amount cannot be null", isValid: false);
      amountController.clear();
      return;
    }

    amountController.text = value;
    final amount = double.tryParse(value.replaceAll('₦', '').trim());
    if (amount == null) {
      state = state.copyWith(errorMessage: "Invalid amount", isValid: false);
      return;
    }

    debugPrint("Validating amount: $amount");
    debugPrint("Min amount: ${state.plan?.amountRange?.minAmount?.toDouble()}");
    debugPrint("Max amount: ${state.plan?.amountRange?.maxAmount?.toDouble()}");

    if (state.plan != null && state.plan!.amountRange != null) {
      final minAmount = state.plan!.amountRange!.minAmount?.toDouble() ?? 0;
      final maxAmount =
          state.plan!.amountRange!.maxAmount?.toDouble() ?? double.infinity;

      if (amount < minAmount) {
        state = state.copyWith(
          errorMessage: "Amount must be at least ₦${minAmount.toMoneyFormat}",
          isValid: false,
        );
      } else if (amount > maxAmount) {
        state = state.copyWith(
          errorMessage: "Amount must not exceed ₦${maxAmount.toMoneyFormat}",
          isValid: false,
        );
      } else {
        // valid range
        state =
            state.copyWith(amount: value, errorMessage: null, isValid: true);
      }
    } else {
      // if no plan is selected or no range, treat as valid
      state = state.copyWith(amount: value, errorMessage: null, isValid: true);
    }
  }

  void submit() {
    if (state.isValid) {
      navigator.pushNamed(InvestmentPaymentSummaryScreen.routeName);
    }
  }

  void reset() {
    amountController.clear();
    state = SelectedInvestmentState();
  }
}
