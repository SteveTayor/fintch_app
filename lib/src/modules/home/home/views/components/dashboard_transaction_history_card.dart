import "package:flutter/material.dart";

import "../../../../../reuseable/components/transaction_history_tile.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";

class DashboardTransactionHistoryCard extends StatelessWidget {
  const DashboardTransactionHistoryCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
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
                onPressed: () {},
                style: TextButton.styleFrom(
                  foregroundColor: const Color(0xFF4E4B66),
                ),
                child: const Text("See all >"),
              ),
            ],
          ),
          const TransactionHistoryTile(
            amount: '30,000',
            isCredit: false,
            title: "NIP TRANSFER",
            subTitle: "2024-01-04 : 10:29:38AM",
            addShadow: true,
          ),
        ],
      ),
    );
  }
}
