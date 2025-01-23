import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../configs/route_config.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";
import "../../../../../reuseable/utils/show_lenda_dialog.dart";
import "../../../pay_bills/views/pay_bills_screen.dart";
import "../../providers/home_provider.dart";
import "../dialogs/fund_wallet_dialog.dart";
import "../dialogs/make_transfer_dialog.dart";
import "dashboard_payment_button.dart";

class DashboardPaymentButtons extends ConsumerWidget {
  const DashboardPaymentButtons({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(homeProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              "Payments",
              style: context.textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              DashboardPaymentButton(
                icon: AppAssets.fundWalletIcon,
                text: "Fund Wallet",
                onPressed: () => showLendaDialog(
                  dialog: FundWalletDialog(
                    provider.wallet.data!.wallet.walletIdAccountNumber,
                  ),
                ),
              ),
              DashboardPaymentButton(
                icon: AppAssets.transferIcon,
                text: "Make Transfer",
                onPressed: () =>
                    showLendaDialog(dialog: const MakeTransferDialog()),
              ),
              DashboardPaymentButton(
                icon: AppAssets.billPaymentIcon,
                text: "Bill Payment",
                onPressed: () => navigator.pushNamed(PayBillsScreen.routeName),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
