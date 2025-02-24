import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/app_assets.dart";
import "../../../../reuseable/components/app_svg_image.dart";
import "../../../../reuseable/components/async_value/app_empty_state.dart";
import "../../../../reuseable/components/async_value/app_future_builder.dart";
import "../../../../reuseable/providers/global_provider.dart";
import "components/all_loans_view.dart";
import "components/approved_loans_view.dart";
import "components/get_loan_button.dart";
import "components/loan_status_cards.dart";
import "components/loan_view_tab_bar.dart";
import "components/paid_loans_view.dart";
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

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(310),
        child: Padding(
          padding: const EdgeInsets.only(top: 70),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // const LoanAndGuarantorChips(),
              const LoanStatusCards(),
              const GetLoanButton(),
              LoanViewTabBar(controller: controller),
            ],
          ),
        ),
      ),
      body: AppFutureBuilder(
        state: state.loans,
        loading: const Center(child: CircularProgressIndicator()),
        empty: AppEmptyState(
          image: AppSvgImage(
            AppAssets.loanViewEmptyState,
            width: 200,
            height: 200,
          ),
          explanation: "Get a loan to boost your business",
          onRefresh: gp.getLoans,
        ),
        onData: (loanRecords) {
          var activeLoans =
              loanRecords.where((r) => r.approvalStatus == "approved").toList();
          var pendingLoans =
              loanRecords.where((r) => r.approvalStatus == "pending").toList();
          var paidLoans = loanRecords.where((r) => r.status == "paid").toList();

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
    );
  }
}
