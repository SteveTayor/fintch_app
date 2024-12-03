import "package:flutter/material.dart";

import "../../../../../configs/app_assets.dart";
import "dashboard_payment_button.dart";

class DashboardPaymentButtons extends StatelessWidget {
  const DashboardPaymentButtons({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
padding: const EdgeInsets.symmetric(horizontal: 16),      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          DashboardPaymentButton(
            icon: AppAssets.fundWalletIcon,
            text: "Fund Wallet",
            onPressed: () {},
          ),
          DashboardPaymentButton(
            icon: AppAssets.transferIcon,
            text: "Make Transfer",
            onPressed: () {},
          ),
          DashboardPaymentButton(
            icon: AppAssets.billPaymentIcon,
            text: "Bill Payment",
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}
