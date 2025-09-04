import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../configs/route_config.dart";
import "../../../../../configs/theme/app_colors.dart";
import "../../../../../reuseable/components/async_value/app_error_state.dart";
import "../../../../../reuseable/components/async_value/app_future_builder.dart";
import "../../../../../reuseable/providers/global_provider.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";
import "../../../../../reuseable/utils/extensions/num_extension.dart";
import "../../../../../reuseable/utils/extensions/string_extension.dart";
import "../../../../../reuseable/utils/show_lenda_dialog.dart";
import "../../../wallet_transaction_history/views/components/updated/wallet_transaction_history_screen.dart";
import "../../../wallet_transaction_history/views/wallet_transaction_history_screen.dart";
import "../../providers/home_provider.dart";
import "../dialogs/fund_wallet_dialog.dart";
import "balance_card.dart";
import "balance_card_shimmer.dart";

// class BalanceCardPageView extends ConsumerWidget {
//   const BalanceCardPageView({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final provider = ref.watch(homeProvider);
//     final global = ref.watch(globalProvider);
//     final loanStat = global.loanStatistics;
//     final dashboard = global.loanBalance;

//     String? loanAmountText = "*****";
//     String? investmentBalance = "*****";
//     // Show loader while still loading
//     if (dashboard.isLoading || loanStat.isLoading) {
//       return const BalanceCardShimmer();
//     }
//     // To Safely access the loanBalanceData only if everything is loaded
//     final walletBalanceData = dashboard.maybeWhen(
//       data: (data) => data?.loanBalanceData,
//       orElse: () => null,
//     );

//     if (provider.showBalance &&
//         dashboard is AsyncData &&
//         dashboard.value != null &&
//         walletBalanceData != null) {
//       loanAmountText =
//           loanStat.value?.totalLoanAmount?.toString().formatMoney ?? "₦0.00";
//       investmentBalance = provider.investmentBalance.toMoneyFormat;
//     } else if (provider.showBalance) {
//       loanAmountText = "0.00";
//       investmentBalance = "0.00";
//     }

//     // if (provider.showBalance &&
//     //     dashboard is AsyncData &&
//     //     dashboard.value != null) {
//     //   loanAmountText = loanStat.value!.totalLoanAmount.toString().formatMoney;
//     // walletBalanceData!.loanBalance.formatMoney;
//     // walletBalanceData?.loanBalance == ""
//     //     ? "₦0.00"
//     //     : walletBalanceData.loanBalance.formatMoney;

//     // investmentBalance = walletBalanceData!.investmentBalance.formatMoney;
//     //  walletBalanceData?.investmentBalance == ""
//     //     ? "₦0.00"
//     //     : ;
//     // }
//     // final walletAsync = global.walletBalance;
//     // final loanAsync = global.loanBalances;

//     // final walletBalance = walletAsync.maybeWhen(
//     //   data: (data) => data?.accountBalance ?? 0,
//     //   orElse: () => 0,
//     // );

//     // final loanBalance = loanAsync.maybeWhen(
//     //   data: (data) => data?.totalLoanAmount.toString() ?? 0,
//     //   orElse: () => 0,
//     // );

//     final walletId =
//         ref.read(homeProvider).wallet?.data?.wallet.walletIdAccountNumber ?? "";

//     return SizedBox(
//       height: context.height * .29,
//       child: PageView(
//         controller: provider.pageController,
//         children: [
//           BalanceCard(
//             title: "Wallet Balance",
//             amount: !provider.showBalance
//                 ? "*****"
//                 : provider.wallet?.data!.wallet.availableBalance.formatMoney ??
//                     "",
//             icon: AppAssets.walletIcon,
//             amountColor: const Color(0xFF054B99),
//             actionText: "Fund Wallet",
//             showAccountDetails: true,
//             accountNumber: walletId,
//             isVisible: provider.showBalance,
//             label: "Transaction",
//             onToggleBalanceVisibility: provider.toggleBalanceVisibility,
//             onActionButtonPressed: () => showLendaDialog(
//               dialog: FundWalletDialog(
//                 provider.wallet?.data!.wallet.walletIdAccountNumber ?? "",
//               ),
//             ),
//             onTransactionHistory: () =>
//                 // navigator.pushNamed(WalletTransactionHistoryScreen.routeName),
//                 navigator
//                     .pushNamed(UpdatedWalletTransactionHistoryScreen.routeName),
//           ),
//           BalanceCard(
//             title: "Loan Balance",
//             amount: loanAmountText,
//             icon: AppAssets.loanBalanceIcon,
//             textColor: AppColors.white,
//             actionText: "View Loan",
//             hasGradient: true,
//             onToggleBalanceVisibility: provider.toggleBalanceVisibility,
//             onActionButtonPressed: () => provider.onViewLoan(),
//             isVisible: provider.showBalance,
//             label: "Loan",
//             onTransactionHistory: () => provider.onViewLoan(),
//             // navigator.pushNamed(LoanHistoryScreen.routeName),
//           ),
//           BalanceCard(
//             title: "My Investment",
//             amount: investmentBalance,
//             icon: AppAssets.investmentBalanceIcon,
//             textColor: AppColors.white,
//             actionText: "View Investment",
//             label: "Investment",
//             isVisible: provider.showBalance,
//             backgroundColor: const Color(0xFF06A77D),
//             buttonBackgroundColor: AppColors.white,
//             actionTextColor: AppColors.black,
//             onToggleBalanceVisibility: provider.toggleBalanceVisibility,
//             onActionButtonPressed: () => provider.onEarnWithUs(),
//             onTransactionHistory: () => provider.onViewInvestment(),
//           ),
//         ],
//       ),
//     );
//   }
// }
class BalanceCardPageView extends ConsumerWidget {
  const BalanceCardPageView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(homeProvider);
    final global = ref.watch(globalProvider);

    return AppFutureBuilder(
      state: global.loanBalance, // Primary state to watch
      loading: const BalanceCardShimmer(),
      empty: const BalanceCardShimmer(), // Or a custom empty state
      onRefreshOrTryAgain: () async {
        // await ref.read(homeProvider).onRefreshAll();
        await ref.read(globalProvider.notifier).getLoanDetails();
        await ref.read(globalProvider.notifier).getLoanBalance();
        await ref.read(homeProvider).refreshWallet();
      },
      onError: (error, stackTrace) {
        Future.delayed(const Duration(seconds: 60), () {
          // only retry if still error
          final latest = ref.read(globalProvider).loanBalance;
          if (latest.hasError) {
            ref.read(globalProvider.notifier).getLoanDetails();
            // ref.read(globalProvider.notifier).getLoanStatistics();
            ref.read(globalProvider.notifier).getInvestmentBalance();
            ref.read(homeProvider.notifier).refreshWallet();
          }
        });
        return const BalanceCardShimmer();
      },
      onData: (dashData) {
        final loanStatAsync = global.loanStatistics;

        // If loanStatistics has an error, show AppErrorState so user can retry
        // If loanStatistics has an error, retry silently in background
        if (loanStatAsync.hasError) {
          Future.delayed(const Duration(seconds: 40), () {
            // only retry if still in error state
            final latest = ref.read(globalProvider).loanStatistics;
            if (latest.hasError) {
              // ref.read(globalProvider.notifier).getLoanDetails();
              ref.read(globalProvider.notifier).getLoanStatistics();
              // ref.read(globalProvider.notifier).getInvestmentBalance();
            }
          });

          // show shimmer while retrying
          return const BalanceCardShimmer();
        }
        if (loanStatAsync.isLoading) {
          // show shimmer / placeholder to avoid crashes
          return const BalanceCardShimmer();
        }
        final loanStat =
            global.loanStatistics.value; // Safe if wrapped in .when()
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
              BalanceCard(
                title: "Wallet Balance",
                amount: !provider.showBalance
                    ? "*****"
                    : provider.wallet?.data!.wallet.availableBalance
                            .formatMoney ??
                        " Wallet not available",
                icon: AppAssets.walletIcon,
                amountColor: const Color(0xFF054B99),
                actionText: "Fund Wallet",
                showAccountDetails: true,
                accountNumber: walletId,
                isVisible: provider.showBalance,
                label: "Transaction",
                onToggleBalanceVisibility: provider.toggleBalanceVisibility,
                onActionButtonPressed: () => showLendaDialog(
                  dialog: FundWalletDialog(
                    provider.wallet?.data!.wallet.walletIdAccountNumber ??
                        "Wallet not available",
                  ),
                ),
                onTransactionHistory: () => navigator
                    .pushNamed(UpdatedWalletTransactionHistoryScreen.routeName),
              ),
              BalanceCard(
                title: "Loan Balance",
                amount: loanAmountText,
                icon: AppAssets.loanBalanceIcon,
                textColor: AppColors.white,
                actionText: "View Loan",
                hasGradient: true,
                onToggleBalanceVisibility: provider.toggleBalanceVisibility,
                onActionButtonPressed: () => provider.onViewLoan(),
                isVisible: provider.showBalance,
                label: "Loan",
                onTransactionHistory: () => provider.onViewLoan(),
              ),
              BalanceCard(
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
