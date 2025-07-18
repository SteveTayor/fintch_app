import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/async_value/app_future_builder.dart";
import "../../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../../reuseable/providers/global_provider.dart";
import "../../providers/loan_provider.dart";

class PayLoanButton extends ConsumerWidget {
  const PayLoanButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(globalProvider);
    final gp = ref.read(globalProvider.notifier);
    final provider = ref.read(loanProvider);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: AppFutureBuilder(
        state: state.loans,
        onRefreshOrTryAgain: gp.getLoans,
        loading: const AppElevatedButton(
          text: "Checking...",
          shape: StadiumBorder(),
          foregroundColor: Color(0xFF06A77D),
          fixedSize: Size.fromHeight(45),
        ),
        empty: const SizedBox(), // no loans, don't show button
        onData: (loans) {
          final hasApprovedUnpaidLoan = loans.any(
            (loan) =>
                loan.approvalStatus == "approved" && loan.status != "paid",
          );

          if (!hasApprovedUnpaidLoan) return const SizedBox();

          return AppElevatedButton(
            text: "Pay Loan",
            backgroundColor: const Color(0xFF06A77D),
            shape: const StadiumBorder(),
            fixedSize: const Size.fromHeight(45),
            onPressed: provider.onPayLoan,
          );
        },
      ),
    );
  }
}
