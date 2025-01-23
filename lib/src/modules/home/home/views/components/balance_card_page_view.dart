import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../configs/route_config.dart";
import "../../../../../configs/theme/app_colors.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";
import "../../../../../reuseable/utils/extensions/string_extension.dart";
import "../../../../../reuseable/utils/show_lenda_dialog.dart";
import "../../../wallet_transaction_history/views/wallet_transaction_history_screen.dart";
import "../../providers/home_provider.dart";
import "../dialogs/fund_wallet_dialog.dart";
import "balance_card.dart";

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
            amount: provider.wallet.data!.wallet.availableBalance.formatMoney,
            icon: AppAssets.walletIcon,
            amountColor: const Color(0xFF054B99),
            actionText: "Fund Wallet",
            showAccountDetails: true,
            accountNumber: provider.wallet.data!.wallet.walletIdAccountNumber,
            onActionButtonPressed: () => showLendaDialog(
              dialog: FundWalletDialog(
                provider.wallet.data!.wallet.walletIdAccountNumber,
              ),
            ),
            onTransactionHistory: () =>
                navigator.pushNamed(WalletTransactionHistoryScreen.routeName),
          ),
          BalanceCard(
            title: "Loan Balance",
            amount: "0.00",
            icon: AppAssets.loanBalanceIcon,
            textColor: AppColors.white,
            actionText: "View Loan",
            hasGradient: true,
            onActionButtonPressed: () {},
            onTransactionHistory: () {},
          ),
          BalanceCard(
            title: "My Investment",
            amount: "135,000.00",
            icon: AppAssets.investmentBalanceIcon,
            textColor: AppColors.white,
            actionText: "View Investment",
            backgroundColor: const Color(0xFF06A77D),
            buttonBackgroundColor: AppColors.white,
            actionTextColor: AppColors.black,
            onActionButtonPressed: () {},
            onTransactionHistory: () {},
          ),
        ],
      ),
    );
  }
}
