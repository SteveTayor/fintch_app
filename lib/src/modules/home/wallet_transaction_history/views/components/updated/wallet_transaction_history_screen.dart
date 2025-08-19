import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "../../../../../../reuseable/components/inactivity_wrapper.dart";
import "../../../../../../services/inactivity/inactivity_service.dart";
import "../../../provider/wallet_transaction_provider.dart";
import "../month_selector.dart";
import "../wallet_history_list.dart";
import "../wallet_transaction_history_appbar.dart";

class UpdatedWalletTransactionHistoryScreen extends ConsumerStatefulWidget {
  static const routeName = "/updated_wallet_transaction_history";
  const UpdatedWalletTransactionHistoryScreen({super.key});

  @override
  ConsumerState<UpdatedWalletTransactionHistoryScreen> createState() =>
      _UpdatedWalletTransactionHistoryScreenState();
}

class _UpdatedWalletTransactionHistoryScreenState
    extends ConsumerState<UpdatedWalletTransactionHistoryScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref.read(transactionHistoryProvider.notifier).loadTransactions(),
    );
  }

  @override
  void dispose() {
    // Clean up inactivity service when app is disposed
    InactivityService.instance.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return const InactivityWrapper(
      child: Scaffold(
        appBar: WalletHistoryAppBar(),
        body: Column(
          children: [
            // Month selector and summary section
            MonthSelectorSection(),

            // Transaction list
            Expanded(
              child: WalletHistoryList(),
            ),
          ],
        ),
      ),
    );
  }
}
