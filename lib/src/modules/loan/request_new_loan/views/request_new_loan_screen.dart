import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../reuseable/components/app_bar_text.dart";
import "../../../../reuseable/components/app_scaffold.dart";
import "../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../reuseable/components/inactivity_wrapper.dart";
import "../providers/request_new_loan_provider.dart";
import "components/loan_summary_view.dart";
import "components/request_loan_view.dart";

class RequestNewLoanScreen extends ConsumerWidget {
  static const routeName = "/request_new_loan";
  const RequestNewLoanScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(requestNewLoanProvider);
    final provider = ref.read(requestNewLoanProvider.notifier);

    return InactivityWrapper(
      child: AppScaffold(
        canPop: state.canPop,
        onPopInvokedWithResult: (p0, p1) => provider.onBackPressed(context),
        appBar: AppBar(
          leading: AppBarBackButton(
              onBackPressed: () => provider.onBackPressed(context)),
          title: const AppBarText("Request New Loan"),
          centerTitle: true,
        ),
        body: PageView(
          physics: const NeverScrollableScrollPhysics(),
          controller: provider.pageController,
          children: const [
            RequestLoanView(),
            LoanSummaryView(),
          ],
        ),
      ),
    );
  }
}
