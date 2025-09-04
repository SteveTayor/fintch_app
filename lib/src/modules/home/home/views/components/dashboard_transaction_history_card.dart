import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/async_value/app_empty_state.dart";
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
    final isCredit = tx?.credit != null ? true : false;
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
          // if (tx == null) ...[
          //   Text(
          //     "No recent transactions",
          //     style: Theme.of(context).textTheme.bodySmall,
          //   )
          // ] else ...[
          //   // TransactionHistoryTile(
          //   //   amount: tx.credit != null
          //   //       ? tx.credit.toString()
          //   //       : tx.debit.toString(),
          //   //   isCredit: tx.credit != null ? true : false,
          //   //   // title: isCredit ? tx.fromAccountName! : tx.toAccountName! ?? "",
          //   //   title: (tx.narration!.toLowerCase().contains("bill payment") ||
          //   //           tx.narration!.toLowerCase().contains("cable") ||
          //   //           tx.narration!
          //   //               .toLowerCase()
          //   //               .contains("data bundle purchase") ||
          //   //           tx.narration!.toLowerCase().contains("airtime"))
          //   //       ? tx.narration!
          //   //       : (isCredit ? tx.fromAccountName! : tx.toAccountName! ?? "-"),
          //   //   subTitle: tx.createdAt.formatDateTimeForUser,
          //   //   addShadow: true,
          //   //   onTap: () {
          //   //     Navigator.pushNamed(context, TransactionDetailsScreen.routeName,
          //   //         arguments: tx);
          //   //   },
          //   // ),

          //   TransactionHistoryTile(
          //     amount: tx.credit != null
          //         ? tx.credit.toString()
          //         : tx.debit?.toString() ?? "0.00",
          //     isCredit: isCredit,
          //     title: (tx.narration?.toLowerCase().contains("bill payment") ==
          //                 true ||
          //             tx.narration?.toLowerCase().contains("cable") == true ||
          //             tx.narration
          //                     ?.toLowerCase()
          //                     .contains("data bundle purchase") ==
          //                 true ||
          //             tx.narration?.toLowerCase().contains("airtime") == true)
          //         ? (tx.narration ?? "-")
          //         : (isCredit
          //             ? (tx.fromAccountName ?? "-")
          //             : (tx.toAccountName ?? "-")),
          //     subTitle: tx.createdAt.formatDateTimeForUser ?? "",
          //     addShadow: true,
          //     onTap: () {
          //       Navigator.pushNamed(
          //         context,
          //         TransactionDetailsScreen.routeName,
          //         arguments: tx,
          //       );
          //     },
          //   )
          // ]
          Builder(builder: (innerCtx) {
            try {
              // If no transaction yet, show your AppEmptyState with Refresh button
              if (tx == null) {
                return AppEmptyState(
                  explanation: "No recent transactions",
                  onRefresh: () {
                    // call the same safe fetch method you already have in HomeProvider
                    provider.fetchRecentTransaction();
                  },
                );
              }

              // Build the tile the same as before, but with safe null-aware calls
              final amountText = tx.credit != null
                  ? tx.credit.toString()
                  : tx.debit?.toString() ?? "0.00";

              final narration = tx.narration ?? "-";
              final narrationLower = narration.toLowerCase();
              final shouldShowNarration =
                  narrationLower.contains("bill payment") ||
                      narrationLower.contains("cable") ||
                      narrationLower.contains("data bundle purchase") ||
                      narrationLower.contains("airtime");

              final title = shouldShowNarration
                  ? narration
                  : (isCredit
                      ? (tx.fromAccountName ?? "-")
                      : (tx.toAccountName ?? "-"));

              final subTitle = tx.createdAt?.formatDateTimeForUser ?? "";

              return TransactionHistoryTile(
                amount: amountText,
                isCredit: isCredit,
                title: title,
                subTitle: subTitle,
                addShadow: true,
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    TransactionDetailsScreen.routeName,
                    arguments: tx,
                  );
                },
              );
            } catch (e, st) {
              // If anything synchronous throws while building, show a friendly retry UI.
              // We do not rethrow to avoid Flutter's ErrorWidget (red screen).
              // Optionally log the error to your crash service here.
              String errorMsg = "Could not load recent transactions.";
              if (e.toString().contains("ThrottlerException") ||
                  e.toString().contains("Too many requests")) {
                errorMsg = "Could not load recent transactions.";
              } else if (e.toString().contains("SocketException")) {
                errorMsg = "No internet connection.";
              }
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 12.0),
                child: Column(
                  children: [
                    Text(
                      errorMsg,
                      style: Theme.of(context).textTheme.bodySmall,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    TextButton(
                      onPressed: () {
                        provider.fetchRecentTransaction();
                      },
                      child: const Text("Try again"),
                    ),
                  ],
                ),
              );
            }
          }),
        ],
      ),
    );
  }
}
