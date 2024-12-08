import "../../../../../configs/app_assets.dart";
import "../../../../../configs/theme/app_colors.dart";
import "../../../../../reuseable/utils/extensions/context.dart";
import "../../providers/home_provider.dart";
import "balance_card.dart";
import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

class BalanceCardPageView extends ConsumerWidget {
  const BalanceCardPageView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(homeProvider);
    return SizedBox(
      height: context.height * .27,
      child: PageView(
        controller: provider.pageController,
        children: [
          BalanceCard(
            title: "Wallet Balance",
            amount: "120,000.00",
            icon: AppAssets.walletIcon,
            amountColor: const Color(0xFF054B99),
            actionText: "Fund Wallet",
            showAccountDetails: true,
          ),
          BalanceCard(
            title: "Loan Balance",
            amount: "0.00",
            icon: AppAssets.loanBalanceIcon,
            textColor: AppColors.white,
            actionText: "View Loan",
            hasGradient: true,
          ),
          BalanceCard(
            title: "My Investment",
            amount: "135,000.00",
            icon: AppAssets.investmentBalanceIcon,
            textColor: AppColors.white,
            actionText: "View Loan",
            backgroundColor: const Color(0xFF06A77D),
            buttonBackgroundColor: AppColors.white,
            actionTextColor: AppColors.black,
          ),
        ],
      ),
    );
  }
}
