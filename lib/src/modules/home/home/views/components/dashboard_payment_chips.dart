import "package:flutter/material.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../reuseable/utils/show_lenda_dialog.dart";
import "../dialogs/generate_wallet_dialog.dart";
import "dashboard_payment_chip.dart";

class DashboardPaymentChips extends StatelessWidget {
  const DashboardPaymentChips({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: Row(
            children: [
              DashboardPaymentChip(
                icon: AppAssets.investIcon,
                text: "Save with ARM",
                backgroundColor: const Color(0xFFE9A79B),
                iconColor: const Color(0xFF6B1400),
                onPressed: () {},
              ),
              DashboardPaymentChip(
                icon: AppAssets.investIcon,
                text: "Earn with us",
                backgroundColor: const Color(0xFF85FBDD),
                iconColor: const Color(0xFF06A77D),
                onPressed: () {},
              ),
              DashboardPaymentChip(
                icon: AppAssets.fileIcon,
                text: "E Statment",
                backgroundColor: const Color(0xFFD9D9D9),
                iconColor: const Color(0xFF054B99),
                onPressed: () =>
                    showLendaDialog(dialog: const GenerateWalletDialog()),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
