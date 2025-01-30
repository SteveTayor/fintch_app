import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../reuseable/providers/global_provider.dart";
import "components/balance_card_page_indicator.dart";
import "components/balance_card_page_view.dart";
import "components/dashboard_payment_buttons.dart";
import "components/dashboard_payment_chips.dart";
import "components/dashboard_shortcuts.dart";
import "components/dashboard_transaction_history_card.dart";
import "components/home_app_bar.dart";
import "components/reward_for_referral_card.dart";

class HomeView extends ConsumerStatefulWidget {
  const HomeView({super.key});

  @override
  ConsumerState<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends ConsumerState<HomeView> {
  @override
  void initState() {
    ref.read(globalProvider.notifier).repeatedlyCallBalance();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const HomeAppBar(),
      body: ListView(
        children: const [
          BalanceCardPageView(),
          BalanceCardPageIndicator(),
          DashboardPaymentButtons(),
          DashboardPaymentChips(),
          DashboardShortcuts(),
          DashboardTransactionHistoryCard(),
          RewardForReferralCard(),
          SizedBox(height: 50),
        ],
      ),
    );
  }
}
