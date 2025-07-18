import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../configs/route_config.dart";
import "../../../../../configs/theme/app_colors.dart";
import "../../../../../reuseable/utils/extensions/num_extension.dart";
import "../../../../../reuseable/utils/show_text.dart";
import "../../../../home/home/providers/home_provider.dart";
import "../../../lend_with_tradelenda/lend_with_tradelenda/views/lend_with_tradelenda_screen.dart";
import "../../../save_with_arm/views/save_with_arm_screen.dart";
import "investment_balance_card.dart";

class InvestViewBalanceCards extends ConsumerWidget {
  const InvestViewBalanceCards({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(homeProvider);
    final investmentBalance = provider.investmentBalance.toMoneyFormat;
    return Padding(
      padding: const EdgeInsets.only(top: 42, left: 16, right: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          InvestmentBalanceCard(
            text: "Lend with Trade Lenda",
            textColor: AppColors.white,
            icon: AppAssets.investViewIcon1,
            aestheticImage: AppAssets.investViewAesthetics1,
            actionText: "Lend Now",
            amount: investmentBalance,
            backgroundColor: const Color(0xFF38B997),
            onpressed: () {
              navigator.pushNamed(
                InvestmentPlansScreen.routeName,
                arguments: false, // isArm = false
              );
            },
          ),
          InvestmentBalanceCard(
            text: "Save with ARM",
            textColor: AppColors.black,
            icon: AppAssets.investViewIcon2,
            aestheticImage: AppAssets.investViewAesthetics2,
            actionText: "Save Now",
            amount: "0.00",
            backgroundColor: const Color(0xFFD9DBE9),
            onpressed: () => showText("coming soon"),
            // navigator.pushNamed(
            //   InvestmentPlansScreen.routeName,
            //   arguments: true, // isArm = false
            // ),
            // navigator.pushNamed(SaveWithArmScreen.routeName),
          ),
        ],
      ),
    );
  }
}
