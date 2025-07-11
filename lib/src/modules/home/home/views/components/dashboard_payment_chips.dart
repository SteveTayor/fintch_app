import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../configs/app_assets.dart";
import "../../providers/home_provider.dart";
import "dashboard_payment_chip.dart";

class DashboardPaymentChips extends ConsumerWidget {
  const DashboardPaymentChips({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(homeProvider);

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
                textColor: const Color(0xFF6B1400),
                text: "Save with ARM",
                backgroundColor: const Color(0xFFE9A79B),
                iconColor: const Color(0xFF6B1400),
                onPressed: provider.onSaveWithArm,
              ),
              DashboardPaymentChip(
                icon: AppAssets.investIcon,
                textColor: const Color(0xFF06A77D),
                text: "Earn with us",
                backgroundColor: const Color(0xFF85FBDD),
                iconColor: const Color(0xFF06A77D),
                onPressed: provider.onEarnWithUs,
              ),
              DashboardPaymentChip(
                icon: AppAssets.fileIcon,
                text: "E Statment",
                textColor: const Color(0xFF054B99),
                backgroundColor: const Color(0xFFD9D9D9),
                iconColor: const Color(0xFF054B99),
                onPressed: provider.onEstatement,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
