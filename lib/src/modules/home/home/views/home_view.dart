import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../reuseable/components/inactivity_wrapper.dart";
import "../../../../reuseable/providers/global_provider.dart";
import "../../../../services/inactivity/inactivity_service.dart";
import "../../wallet_transaction_history/provider/wallet_transaction_provider.dart";
import "../providers/home_provider.dart";
import "components/balance_card_page_indicator.dart";
import "components/balance_card_page_view.dart";
import "components/complete_profile_button.dart";
import "components/dashboard_payment_buttons.dart";
import "components/dashboard_payment_chips.dart";
import "components/dashboard_shortcuts.dart";
import "components/dashboard_transaction_history_card.dart";
import "components/home_app_bar.dart";
import "components/reward_for_referral_card.dart";
import "components/updated_balance_card/components/animated_balance_card_pageview.dart";

class HomeView extends ConsumerStatefulWidget {
  const HomeView({super.key});

  @override
  ConsumerState<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends ConsumerState<HomeView> {
  bool _hasInitialized = false;

  // @override
  // void initState() {
  //   super.initState();
  //   // Defer transaction loading to avoid build-time modifications
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     if (!_hasInitialized) {
  //       _hasInitialized = true;
  //       ref.read(transactionHistoryProvider).loadTransactions();
  //     }
  //   });
  // }

  @override
  void dispose() {
    // Clean up inactivity service when app is disposed
    InactivityService.instance.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return InactivityWrapper(
      child: Scaffold(
        appBar: const HomeAppBar(),
        body: RefreshIndicator(
          onRefresh: () async {
            // await ref.read(homeProvider).refreshWallet();
            // await ref.read(transactionHistoryProvider).loadTransactions();
            // await ref.read(globalProvider.notifier).getLoanDetails();
            // await ref.read(globalProvider.notifier).getLoanBalance();
            await ref.read(homeProvider).onRefreshAll();
          },
          child: ListView(
            children: [
              BalanceCardPageView(),
              BalanceCardPageIndicator(),
              CompleteProfileButton(),
              DashboardPaymentButtons(),
              DashboardPaymentChips(),
              DashboardShortcuts(),
              DashboardTransactionHistoryCard(),
              RewardForReferralCard(),
              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }
}
