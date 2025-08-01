import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/transaction_history_tile.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";
import "../../../../../reuseable/utils/extensions/date_time_extension.dart";
import "../../../transaction_receipt/views/transaction_receipt_screen.dart";
import "../../providers/home_provider.dart";

class DashboardTransactionHistoryCard extends ConsumerWidget {
  const DashboardTransactionHistoryCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tx = ref.watch(dashboardRecentTransactionProvider);
    final provider = ref.read(homeProvider);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Transaction History",
                style: context.textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              TextButton(
                onPressed: () => provider.onSeeAll(),
                style: TextButton.styleFrom(
                  foregroundColor: const Color(0xFF4E4B66),
                ),
                child: const Text("See all >"),
              ),
            ],
          ),
          if (tx == null)
            Text(
              "No recent transactions",
              style: Theme.of(context).textTheme.bodySmall,
            )
          else
            TransactionHistoryTile(
              amount: tx.credit != null
                  ? tx.credit.toString()
                  : tx.debit.toString(),
              isCredit: tx.credit != null ? true : false,
              title: tx.transactionType!,
              subTitle: tx.createdAt.formatDateTimeForUser,
              addShadow: true,
              onTap: () {
                Navigator.pushNamed(
                  context,
                  TransactionDetailsScreen.routeName,
                  arguments: tx,
                );
              },
            ),
        ],
      ),
    );
  }
}
