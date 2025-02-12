import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../reuseable/components/buttons/app_text_button.dart";
import "../../../../reuseable/providers/global_provider.dart";
import "../providers/home_provider.dart";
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
          CompleteProfileButton(),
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

class CompleteProfileButton extends ConsumerWidget {
  const CompleteProfileButton({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(homeProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Your profile is ${provider.userProfile.profileProgress!}% complete",
          ),
          AppTextButton(
            text: "Complete Profile",
            onPressed: provider.onCompleteProfile,
          ),
        ],
      ),
    );
  }
}
