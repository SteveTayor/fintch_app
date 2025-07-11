import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../configs/theme/app_colors.dart";
import "../../../../../reuseable/components/async_value/app_future_builder.dart";
import "../../../../../reuseable/providers/global_provider.dart";
import "../../../../../reuseable/utils/extensions/num_extension.dart";
import "loan_status_card.dart";

class LoanStatusCards extends ConsumerWidget {
  const LoanStatusCards({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gs = ref.watch(globalProvider);
    // final gp = ref.read(globalProvider.notifier);

    return AppFutureBuilder(
      state: gs.loanStatistics,
      loading: const _LoanBalances(),
      empty: const _LoanBalances(),
      onError: (p0, p1) => const _LoanBalances(),
      onData: (balances) => SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: _LoanBalances(
            approvedAmount:
                (balances!.totalApprovedLoanAmount ?? 0).toMoneyFormat,
            pendingAmount: (balances.totalPendingLoanAmount ?? 0).toMoneyFormat,
            paidAmount: (balances.totalPaidLoanAmount ?? 0).toMoneyFormat,
          ),
        ),
      ),
    );
  }
}

class _LoanBalances extends StatelessWidget {
  const _LoanBalances({
    this.approvedAmount,
    this.pendingAmount,
    this.paidAmount,
  });

  final String? approvedAmount;
  final String? pendingAmount;
  final String? paidAmount;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        LoanStatusCard(
          text: "Approved",
          amount: approvedAmount ?? "0.00",
          icon: AppAssets.loanApprovedBox,
          backgroundImage: AppAssets.loanBalanceBg1,
        ),
        LoanStatusCard(
          text: "Pending",
          amount: pendingAmount ?? "0.00",
          icon: AppAssets.loanPendingBox,
          backgroundImage: AppAssets.loanBalanceBg2,
        ),
        LoanStatusCard(
          text: "Paid",
          textColor: AppColors.black,
          amount: paidAmount ?? "0.00",
          icon: AppAssets.loanPaidBox,
          backgroundImage: AppAssets.loanBalanceBg3,
        ),
      ],
    );
  }
}
