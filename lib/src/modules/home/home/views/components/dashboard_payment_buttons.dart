import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";
import "../../providers/home_provider.dart";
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
                onPressed: provider.onFundWallet,
              ),
              DashboardPaymentButton(
                icon: AppAssets.transferIcon,
                text: "Make Transfer",
                onPressed: provider.onMakeTransfer,
              ),
              DashboardPaymentButton(
                icon: AppAssets.billPaymentIcon,
                text: "Bill Payment",
                onPressed: provider.onBillPayment,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
