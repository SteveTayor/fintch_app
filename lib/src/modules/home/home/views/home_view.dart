
import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/app_assets.dart";
import "../../../../configs/theme/app_colors.dart";
import "../../../../reuseable/components/app_svg_image.dart";
import "components/balance_card.dart";
import "components/balance_card_page_indicator.dart";
import "components/dashboard_payment_buttons.dart";
import "components/dashboard_payment_chips.dart";
import "components/dashboard_short_cuts.dart";
import "components/dashboard_transaction_history_card.dart";
import "components/home_app_bar.dart";

class HomeView extends ConsumerWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // final provider = ref.read(homeProvider);

    return Scaffold(
      appBar: const HomeAppBar(),
      body: ListView(
        children: [
          const BalanceCard(),
          const BalanceCardPageIndicator(),
          const Text("Payments"),
          const DashboardPaymentButtons(),
          const DashboardPaymentChips(),
          const Text("Shortcuts"),
          const DashboardShortCuts(),
          const DashboardTransactionHistoryCard(),
          DecoratedBox(
            decoration: BoxDecoration(
              color: AppColors.white,
              boxShadow: [
                BoxShadow(
                  offset: const Offset(0, 1),
                  blurRadius: 4,
                  color: AppColors.black.withOpacity(.2),
                ),
              ],
            ),
            child: Row(
              children: [
                AppSvgImage(AppAssets.rewardIcon),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Reward for referral"),
                    Text("Invite friends to earn upto ₦5,000 cash"),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
