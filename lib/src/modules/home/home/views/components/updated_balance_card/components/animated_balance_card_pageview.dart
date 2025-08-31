import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../../../configs/app_assets.dart";
import "../../../../../../../configs/route_config.dart";
import "../../../../../../../configs/theme/app_colors.dart";
import "../../../../../../../reuseable/components/async_value/app_error_state.dart";
import "../../../../../../../reuseable/components/async_value/app_future_builder.dart";
import "../../../../../../../reuseable/providers/global_provider.dart";
import "../../../../../../../reuseable/utils/extensions/context_extension.dart";
import "../../../../../../../reuseable/utils/extensions/num_extension.dart";
import "../../../../../../../reuseable/utils/extensions/string_extension.dart";
import "../../../../../../../reuseable/utils/show_lenda_dialog.dart";
import "../../../../../wallet_transaction_history/views/components/updated/wallet_transaction_history_screen.dart";
import "../../../../providers/home_provider.dart";
import "../../../dialogs/fund_wallet_dialog.dart";
import "../../balance_card_shimmer.dart";
import "../animated_balance_card.dart";

// Updated BalanceCardPageView to use the animated version
class AnimatedBalanceCardPageView extends ConsumerWidget {
  const AnimatedBalanceCardPageView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(homeProvider);
    final global = ref.watch(globalProvider);

    return AppFutureBuilder(
      state: global.loanBalance, // Primary state to watch
      loading: const BalanceCardShimmer(),
      empty: const BalanceCardShimmer(), // Or a custom empty state
      onRefreshOrTryAgain: () async {
        await ref.read(homeProvider).refreshWallet();
        await ref.read(globalProvider.notifier).getLoanDetails();
        await ref.read(globalProvider.notifier).getLoanBalance();
      },
      onData: (dashData) {
        final loanStatAsync = global.loanStatistics;

        // If loanStatistics has an error, show AppErrorState so user can retry
        if (loanStatAsync.hasError) {
          final cleanMessage =
              mapErrorToUserFriendlyMessage(loanStatAsync.error!);
          return AppErrorState(
            errorMsg: cleanMessage,
            onTryAgain: () => ref.read(homeProvider).refreshWallet(),
          );
        }
        if (loanStatAsync.isLoading) {
          return const BalanceCardShimmer();
        }

        final loanStat = global.loanStatistics.value;
        String? loanAmountText = "*****";
        String? investmentBalance = "*****";
        final walletBalanceData = dashData?.loanBalanceData;

        if (provider.showBalance &&
            dashData != null &&
            walletBalanceData != null) {
          loanAmountText =
              loanStat?.totalLoanAmount?.toString().formatMoney ?? "₦0.00";
          investmentBalance = provider.investmentBalance.toMoneyFormat;
        } else if (provider.showBalance) {
          loanAmountText = "0.00";
          investmentBalance = "0.00";
        }

        final walletId =
            ref.read(homeProvider).wallet?.data?.wallet.walletIdAccountNumber ??
                "";

        return SizedBox(
          height: context.height * .29,
          child: PageView(
            controller: provider.pageController,
            children: [
              ParticleAssemblyBalanceCard(
                title: "Wallet Balance",
                amount: !provider.showBalance
                    ? "*****"
                    : provider.wallet?.data!.wallet.availableBalance
                            .formatMoney ??
                        "",
                icon: AppAssets.walletIcon,
                amountColor: const Color(0xFF054B99),
                actionText: "Fund Wallet",
                showAccountDetails: true,
                accountNumber: walletId,
                isVisible: provider.showBalance,
                label: "Transaction",
                // animationDuration: const Duration(milliseconds: 1200),
                // delayBetweenPieces: const Duration(milliseconds: 120),
                onToggleBalanceVisibility: provider.toggleBalanceVisibility,
                onActionButtonPressed: () => showLendaDialog(
                  dialog: FundWalletDialog(
                      provider.wallet?.data!.wallet.walletIdAccountNumber ??
                          ""),
                ),
                onTransactionHistory: () => navigator
                    .pushNamed(UpdatedWalletTransactionHistoryScreen.routeName),
              ),
              ParticleAssemblyBalanceCard(
                title: "Loan Balance",
                amount: loanAmountText,
                icon: AppAssets.loanBalanceIcon,
                textColor: AppColors.white,
                actionText: "View Loan",
                hasGradient: true,
                assemblyDuration: const Duration(milliseconds: 2000),
                particleCount: 70,
                onToggleBalanceVisibility: provider.toggleBalanceVisibility,
                onActionButtonPressed: () => provider.onViewLoan(),
                isVisible: provider.showBalance,
                label: "Loan",
                onTransactionHistory: () => provider.onViewLoan(),
              ),
              ParticleAssemblyBalanceCard(
                title: "My Investment",
                amount: investmentBalance,
                icon: AppAssets.investmentBalanceIcon,
                textColor: AppColors.white,
                actionText: "View Investment",
                label: "Investment",
                isVisible: provider.showBalance,
                backgroundColor: const Color(0xFF06A77D),
                buttonBackgroundColor: AppColors.white,
                actionTextColor: AppColors.black,
                assemblyDuration: const Duration(milliseconds: 1600),
                particleCount: 55,
                onToggleBalanceVisibility: provider.toggleBalanceVisibility,
                onActionButtonPressed: () => provider.onEarnWithUs(),
                onTransactionHistory: () => provider.onViewInvestment(),
              ),
            ],
          ),
        );
      },
    );
  }
}
