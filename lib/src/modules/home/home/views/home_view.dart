import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "components/balance_card_page_indicator.dart";
import "components/balance_card_page_view.dart";
import "components/dashboard_payment_buttons.dart";
import "components/dashboard_payment_chips.dart";
import "components/dashboard_short_cuts.dart";
import "components/dashboard_transaction_history_card.dart";
import "components/home_app_bar.dart";
import "components/reward_for_referral_card.dart";

class HomeView extends ConsumerWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // final provider = ref.read(homeProvider);

    return Scaffold(
      appBar: const HomeAppBar(),
      body: ListView(
        children: const [
          BalanceCardPageView(),
          BalanceCardPageIndicator(),
          DashboardPaymentButtons(),
          DashboardPaymentChips(),
          DashboardShortCuts(),
          DashboardTransactionHistoryCard(),
          RewardForReferralCard(),
          SizedBox(height: 50),
        ],
      ),
    );
  }
}
