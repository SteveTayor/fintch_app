import "package:flutter/gestures.dart";
import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "../../../../../reuseable/components/async_value/app_empty_state.dart";
import "../../../../../reuseable/components/async_value/app_future_builder.dart";
import "../../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";
import "../../../../../reuseable/utils/extensions/date_time_extension.dart";
import "../../../../../reuseable/utils/extensions/num_extension.dart";
import "../../../../../reuseable/utils/extensions/string_extension.dart";
import "../../../../invest/payment_summary/views/components/summary_key_value.dart";
import "../../providers/request_new_loan_provider.dart";

class LoanSummaryView extends ConsumerWidget {
  const LoanSummaryView({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(requestNewLoanProvider);
    final provider = ref.read(requestNewLoanProvider.notifier);

    return AppFutureBuilder(
      state: state.summary,
      loading: const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 10,
          children: [
            CircularProgressIndicator(),
            Text("Getting Summary..."),
          ],
        ),
      ),
      empty: AppEmptyState(
        explanation: "This shouldn't have happened.\nPlease try again",
        onRefresh: provider.getSummary,
      ),
      onRefreshOrTryAgain: provider.getSummary,
      onData: (summary) {
        return ListView(
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Center(
                child: Text(
                  "Summary",
                  style: context.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            SummaryKeyValue("Amount", "₦${summary!.amount.formatMoney}"),
            SummaryKeyValue("Tenure", summary.tenor),
            SummaryKeyValue(
              "Number Of Repayments",
              summary.numberOfRepayments.toString(),
            ),
            SummaryKeyValue(
              "Monthly Interest Rate",
              summary.monthlyInterestRate,
            ),
            SummaryKeyValue("Total Interest Rate", summary.totalInterestRate),
            SummaryKeyValue(
              "Payback Schedule",
              summary.paybackSchedule
                  .map((s) => s.formatDateForUser)
                  .join(",\n"),
            ),
            SummaryKeyValue(
              "Final Payback Date",
              summary.finalPaybackDate.formatDateForUser,
            ),
            SummaryKeyValue(
              "Monthly Payback Amount",
              "₦${summary.monthlyPaybackAmount.toMoneyFormat}",
            ),
            SummaryKeyValue(
              "Total Payback Amount",
              "₦${summary.totalPaybackAmount.toMoneyFormat}",
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text.rich(
                TextSpan(
                  children: [
                    const TextSpan(text: "By clicking Apply you agree to our "),
                    TextSpan(
                      text: "Terms and Conditions",
                      recognizer: TapGestureRecognizer()
                        ..onTap = () => provider.onTermsAndConditions(context),
                      style: const TextStyle(
                        color: Colors.blue,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                    const TextSpan(text: " for this loan."),
                  ],
                ),
                textAlign: TextAlign.center,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
              child: AppElevatedButton(
                text: "Apply",
                onPressed: provider.onApply,
              ),
            ),
          ],
        );
      },
    );
  }
}
