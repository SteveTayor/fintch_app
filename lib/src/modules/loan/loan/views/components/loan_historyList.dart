import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/transaction_history_tile.dart";
import "../../../../../reuseable/utils/extensions/date_time_extension.dart";
import "../../../../../reuseable/utils/extensions/num_extension.dart";
import "../../providers/loan_history_provider.dart";

class LoanHistoryList extends ConsumerWidget {
  const LoanHistoryList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(loanHistoryProvider);
    final notifier = ref.read(loanHistoryProvider.notifier);
    final loans = vm.filteredItems;
    final extraLoader = vm.isLoading ? 1 : 0;

    if (vm.isLoading && vm.items.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (!vm.isLoading && loans.isEmpty) {
      return const Center(child: Text("No loans found"));
    }

    return NotificationListener<ScrollNotification>(
      onNotification: (scroll) {
        // if (scroll.metrics.pixels >= scroll.metrics.maxScrollExtent &&
        //     !vm.isLoading &&
        //     vm.hasMore) {
        //   notifier.loadMore();
        // }
        return false;
      },
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: loans.length + extraLoader,
        itemBuilder: (context, index) {
          if (index >= loans.length) {
            return const Center(child: CircularProgressIndicator());
          }

          final loan = loans[index];

          return Padding(
            padding: EdgeInsets.only(top: index == 0 ? 16 : 8),
            child: TransactionHistoryTile(
              isCredit: true,
              title: loan.reason,
              subTitle: loan.createdAt.formatDateTimeForUser,
              amount: loan.amount.toMoneyFormat,
              addShadow: false,
              onTap: () {
                // Navigate to detailed loan screen
              },
            ),
          );
        },
      ),
    );
  }
}
