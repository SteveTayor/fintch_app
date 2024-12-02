import "package:flutter/material.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "../../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../../reuseable/utils/extensions/context.dart";

class BalanceCard extends StatelessWidget {
  const BalanceCard({super.key});

  @override
  Widget build(BuildContext context) {
    final balanceCardWidth = context.width * .8;
    final balanceCardHeight = context.height * .25;
    return Container(
      width: balanceCardWidth,
      height: balanceCardHeight,
      decoration: BoxDecoration(
        color: const Color(0xFFF7F7FC),
        border: Border.all(color: const Color(0xFFD9DBE9)),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        children: [
          AppSvgImage(
            AppAssets.balanceCardAesthetics,
            width: balanceCardWidth,
            height: balanceCardHeight,
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AppSvgImage(AppAssets.walletIcon),
                        const Text("Wallet Balance"),
                        const Icon(Icons.visibility_off_outlined),
                      ],
                    ),
                    const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text("Transaction History"),
                        Icon(Icons.arrow_forward_ios),
                      ],
                    ),
                  ],
                ),
                Text(
                  "₦120,000.00 ",
                  // textAlign: TextAlign.start,
                  style: context.textTheme.headlineLarge,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppElevatedButton(
                      text: "Fund Wallet",
                      onPressed: () {},
                    ),
                    const Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text("Providus Bank"),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text("0123456789"),
                            Icon(Icons.copy),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
