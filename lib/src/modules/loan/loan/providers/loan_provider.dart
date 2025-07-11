import "dart:async";

import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/loading/show_loading.dart";
import "../../../../reuseable/providers/global_provider.dart";
import "../../../../reuseable/utils/show_error.dart";
import "../../../../reuseable/utils/show_text.dart";
import "../../../../services/api/models/loan/guarantor_model.dart";
import "../../../guarantor/guarantors/views/guarantors_screen.dart";
import "../../request_new_loan/providers/request_new_loan_provider.dart";
import "../../request_new_loan/views/request_new_loan_screen.dart";

final loanProvider = Provider((ref) => LoanProvider(ref));

class LoanProvider {
  final Ref _ref;
  LoanProvider(this._ref);

  Future<void> onGetLoan(List<GuarantorModel> guarantors) async {
    // Ensure at least one approved guarantor exists.
    final acceptedGuarantors = guarantors.where((g) => g.status == "accepted");
    if (acceptedGuarantors.isEmpty) {
      showText("You don't have any approved guarantors yet");
      unawaited(navigator.pushNamed(GuarantorsScreen.routeName));
      return;
    }

    // Retrieve pending loans.
    showLoading("checking...");
    await _ref.read(globalProvider.notifier).getPendingLoans();
    final pendingLoanState = _ref.read(globalProvider).pendingLoans;

    // If an error occurred or the loan data is unavailable.
    if (pendingLoanState.hasError) {
      showError("We couldn't check your loan status.\nPlease try again later");
      return;
    }

    final pendingLoans = pendingLoanState.value;

    // If there is any pending loan request, prevent a new one.
    if (pendingLoans!.isNotEmpty &&
        pendingLoans.any((loan) => loan.approvalStatus == "pending")) {
      showError(
        "You already have a pending loan request.\n"
        "Please wait for it to be reviewed",
      );
      return;
    }

    // If no pending loan requests exist, navigate to the new loan screen.
    await navigator.pushNamed(RequestNewLoanScreen.routeName);
    var _ = _ref.refresh(requestNewLoanProvider);
  }

  Future<void> onPayLoan() async {
    showLoading("Checking loan status...");
    await _ref.read(globalProvider.notifier).getLoans();
    final loansState = _ref.read(globalProvider).loans;
    cancelLoading();

    if (loansState.hasError) {
      showError("Failed to fetch your loans. Please try again.");
      return;
    }

    final loans = loansState.value ?? [];
    final unpaidApprovedLoans = loans
        .where(
          (loan) => loan.approvalStatus == "approved" && loan.status != "paid",
        )
        .toList();

    if (unpaidApprovedLoans.isEmpty) {
      showText("No active loan available to pay.");
      return;
    }

    final activeLoan = unpaidApprovedLoans.first;

    if (activeLoan == null) {
      showText("No active loan available to pay.");
      return;
    }

    // Navigate to your repayment flow or screen
  }
}
