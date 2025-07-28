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
                textColor: Colors.white,
                //  Color(0xFF6B1400),
                text: "Save with ARM",
                backgroundColor: const Color(0xFF376FAD),
                iconColor: Colors.white,
                onPressed: provider.onSaveWithArm,
              ),
              DashboardPaymentChip(
                icon: AppAssets.investIcon,
                textColor: Colors.white,
                text: "Earn with us",
                backgroundColor: const Color(0xFF06A77D),
                iconColor: Colors.white,
                onPressed: provider.onEarnWithUs,
              ),
              DashboardPaymentChip(
                icon: AppAssets.fileIcon,
                text: "E Statement",
                textColor: Colors.white,
                backgroundColor: const Color(0xFFF4B740),
                iconColor: Colors.white,
                onPressed: provider.onEstatement,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
