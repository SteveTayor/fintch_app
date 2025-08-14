import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/app_assets.dart";
import "../../../../reuseable/components/app_svg_image.dart";
import "../../../../reuseable/components/async_value/app_empty_state.dart";
import "../../../../reuseable/components/async_value/app_future_builder.dart";
import "../../../../reuseable/components/inactivity_wrapper.dart";
import "../../../../reuseable/providers/global_provider.dart";
import "../../../guarantor/guarantors/views/guarantors_screen.dart";
import "../enum/loan_type.dart";
import "components/all_loans_view.dart";
import "components/approved_loans_view.dart";
import "components/get_loan_button.dart";
import "components/loan_and_guarantor_chips.dart";
import "components/loan_status_cards.dart";
import "components/loan_view_tab_bar.dart";
import "components/paid_loans_view.dart";
import "components/pay_loan_button.dart";
import "components/pending_loans_view.dart";

class LoanView extends ConsumerStatefulWidget {
  const LoanView({
    super.key,
  });

  @override
  ConsumerState<LoanView> createState() => _LoanViewState();
}

class _LoanViewState extends ConsumerState<LoanView>
    with SingleTickerProviderStateMixin {
  late TabController controller;
  LoanTabType selectedTab = LoanTabType.loan;

  @override
  void initState() {
    controller = TabController(length: 4, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(globalProvider);
    final gp = ref.read(globalProvider.notifier);
    // final provider = ref.read(rovider);

    return InactivityWrapper(
      child: Scaffold(
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Static header
              LoanAndGuarantorChips(
                selectedTab: selectedTab,
                onChanged: (tab) => setState(() => selectedTab = tab),
              ),

              if (selectedTab == LoanTabType.loan) ...[
                const LoanStatusCards(),
                Consumer(
                  builder: (context, ref, _) {
                    final loansState = ref.watch(globalProvider).loans;
                    final hasApprovedLoan = loansState.when(
                      data: (loans) => loans.any(
                        (loan) =>
                            loan.approvalStatus == "approved" &&
                            loan.status != "paid",
                      ),
                      loading: () => false,
                      error: (_, __) => false,
                    );

                    if (hasApprovedLoan) {
                      return const Row(
                        children: [
                          Expanded(child: GetLoanButton()),
                          SizedBox(width: 16),
                          Expanded(child: PayLoanButton()),
                        ],
                      );
                    } else {
                      return const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: GetLoanButton(),
                      );
                    }
                  },
                ),
                LoanViewTabBar(controller: controller),
                Expanded(
                  child: AppFutureBuilder(
                    state: state.loans,
                    onRefreshOrTryAgain: gp.getLoans,
                    loading: const Center(child: CircularProgressIndicator()),
                    empty: AppEmptyState(
                      image: AppSvgImage(
                        AppAssets.loanViewEmptyState,
                        width: 200,
                        height: 200,
                      ),
                      explanation: "Get a loan to boost your business",
                      onRefresh: () => gp.getLoans(),
                    ),
                    onData: (loanRecords) {
                      final activeLoans = loanRecords
                          .where((r) => r.approvalStatus == "approved")
                          .toList();
                      final pendingLoans = loanRecords
                          .where((r) => r.approvalStatus == "pending")
                          .toList();
                      final paidLoans =
                          loanRecords.where((r) => r.status == "paid").toList();

                      return TabBarView(
                        controller: controller,
                        children: [
                          AllLoansView(loanRecords, gp.getLoans),
                          ApprovedLoansView(activeLoans, gp.getLoans),
                          PendingLoansView(pendingLoans, gp.getLoans),
                          PaidLoansView(paidLoans, gp.getLoans),
                        ],
                      );
                    },
                  ),
                ),
              ] else ...[
                const Expanded(child: GuarantorsScreen()),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

      // appBar: PreferredSize(
      //   preferredSize: const Size.fromHeight(333),
      //   child: Padding(
      //     padding: const EdgeInsets.only(top: 70),
      //     child: Column(
      //       crossAxisAlignment: CrossAxisAlignment.stretch,
      //       children: [
      //         const LoanAndGuarantorChips(),
      //         const LoanStatusCards(),
      //         const GetLoanButton(),
      //         LoanViewTabBar(controller: controller),
      //       ],
      //     ),
      //   ),
      // ),