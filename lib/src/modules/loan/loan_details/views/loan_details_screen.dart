import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../reuseable/components/app_bar_text.dart";
import "../../../../reuseable/components/app_scaffold.dart";
import "../../../../reuseable/components/async_value/app_empty_state.dart";
import "../../../../reuseable/components/async_value/app_future_builder.dart";
import "../../../../reuseable/components/bottom_nav_for_buttons.dart";
import "../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../reuseable/components/buttons/app_outlined_button.dart";
import "../../../../reuseable/utils/extensions/context_extension.dart";
import "../../../../reuseable/utils/extensions/date_time_extension.dart";
import "../../../../reuseable/utils/extensions/num_extension.dart";
import "../../../../services/api/models/loan/loan_record_model.dart";
import "../../../invest/payment_summary/views/components/summary_key_value.dart";
import "../../offer_letter/views/offer_letter_screen.dart";
import "../providers/loan_detail_provider.dart";

class LoanDetailsScreen extends ConsumerStatefulWidget {
  static const routeName = "/loan_details";
  const LoanDetailsScreen(this.record, {super.key});

  final LoanRecordModel record;

  @override
  ConsumerState<LoanDetailsScreen> createState() => _LoanDetailsScreenState();
}

class _LoanDetailsScreenState extends ConsumerState<LoanDetailsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(loanDetailProvider(widget.record.sId).notifier).getLoanDetail();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(loanDetailProvider(widget.record.sId));
    final provider = ref.watch(loanDetailProvider(widget.record.sId).notifier);

    return AppScaffold(
      appBar: AppBar(
        leading: const AppBarBackButton(),
        title: const AppBarText("Loan Detail"),
      ),
      bottomNavigationBar: AppFutureBuilder(
        state: state,
        onError: (_, __) => const SizedBox.shrink(),
        loading: const SizedBox.shrink(),
        empty: const SizedBox.shrink(),
        onData: (record) => SizedBox(
          child: record?.approvalStatus != "approved"
              ? null
              : BottomNavForButtons(
                  child: AppOutlinedButton(
                    text: "View offer letter",
                    onPressed: () => context.push(OfferLetterScreen(record!)),
                  ),
                ),
        ),
      ),
      body: AppFutureBuilder(
        state: state,
        loading: const Center(child: CircularProgressIndicator()),
        onRefreshOrTryAgain: provider.getLoanDetail,
        empty: AppEmptyState(
          explanation: "This shouldn't have happened, please refresh",
          onRefresh: provider.getLoanDetail,
        ),
        onData: (record) => ListView(
          children: [
            SummaryKeyValue("Reason", record!.reason),
            SummaryKeyValue("Approval Status", record.approvalStatus),
            SummaryKeyValue("Tenure", record.loanTenor),
            SummaryKeyValue("Status", record.status),
            SummaryKeyValue("Amount", "₦${record.amount.toMoneyFormat}"),
            SummaryKeyValue("Loan Type", record.loanType),
            SummaryKeyValue("Interest", "${record.interest}%"),
            SummaryKeyValue(
              "Date of Approval",
              record.dateOfApproval?.formatDateForUser ?? "Not available",
            ),
            SummaryKeyValue(
              "Pay Back Date",
              record.paybackDate?.formatDateForUser ?? "Not available",
            ),
            SummaryKeyValue(
              "Underwriter Reason",
              widget.record.underwriterReason ??
                  record.underwriterNote ??
                  "Not available",
            ),
            SummaryKeyValue(
              "Total Repayment Amount",
              "₦${record.totalrepaymentAmount.toMoneyFormat}",
            ),
          ],
        ),
      ),
    );
  }
}
