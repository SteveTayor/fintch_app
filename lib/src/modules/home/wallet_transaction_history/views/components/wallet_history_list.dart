import "dart:convert";
import "dart:developer";

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/transaction_history_tile.dart";
import "../../../../../reuseable/utils/extensions/date_time_extension.dart";
import "../../../transaction_receipt/views/transaction_receipt_screen.dart";
import "../../provider/wallet_transaction_provider.dart";

class WalletHistoryList extends ConsumerWidget {
  const WalletHistoryList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(transactionHistoryProvider);
    final notifier = ref.read(transactionHistoryProvider.notifier);
    final list = vm.filteredItems;
    final extraLoader = vm.isLoading && vm.hasMore ? 1 : 0;

    //  Loading first page
    if (vm.isLoading && vm.items.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    // No items
    if (!vm.isLoading && list.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off,
              size: 64,
              color: Theme.of(context).disabledColor,
            ),
            const SizedBox(height: 16),
            Text(
              vm.searchTerm.isEmpty
                  ? "No transactions found"
                  : "No transactions match '${vm.searchTerm}'",
              style: Theme.of(context).textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
            if (vm.searchTerm.isNotEmpty) ...[
              const SizedBox(height: 8),
              TextButton(
                onPressed: () => notifier.onClearSearch(),
                child: const Text("Clear search"),
              ),
            ],
          ],
        ),
      );
    }

    return NotificationListener<ScrollNotification>(
      onNotification: (scroll) {
        if (vm.searchTerm.isEmpty &&
            scroll.metrics.pixels >= scroll.metrics.maxScrollExtent &&
            !vm.isLoading &&
            vm.hasMore) {
          notifier.loadMore();
        }
        return false;
      },
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: list.length + extraLoader,
        itemBuilder: (context, i) {
          if (i >= list.length) {
            return const Center(child: CircularProgressIndicator());
          }
          final tx = list[i];
          // final isCredit = tx.credit != null && tx.credit.isNegative;
          final isCredit = tx.credit != null ? true : false;

          // final amount = isCredit ? tx.credit : (tx.debit ?? "0.00");
          final amount =
              tx.credit != null ? tx.credit.toString() : tx.debit.toString();

          return Padding(
            padding: EdgeInsets.only(
              top: i == 0 ? 16 : 8,
            ),
            child: TransactionHistoryTile(
              isCredit: isCredit,
              // title: isCredit ? tx.fromAccountName! : tx.toAccountName!,
              title: (tx.narration!.toLowerCase().contains("bill payment") ||
                      tx.narration!.toLowerCase().contains("cable") ||
                      tx.narration!
                          .toLowerCase()
                          .contains("data bundle purchase") ||
                      tx.narration!.toLowerCase().contains("airtime"))
                  ? tx.narration!
                  : (isCredit ? tx.fromAccountName! : tx.toAccountName!),

              subTitle: tx.createdAt.transactionFormattedDate,
              amount: amount.toString(),
              addShadow: false,
              onTap: () {
                print(
                    "Navigating to TransactionDetailsScreen with transaction: ${jsonEncode(tx.toJson())}");
                Navigator.pushNamed(
                  context,
                  TransactionDetailsScreen.routeName,
                  arguments: tx,
                );
              },
            ),
          );
        },
      ),
    );
  }
}
