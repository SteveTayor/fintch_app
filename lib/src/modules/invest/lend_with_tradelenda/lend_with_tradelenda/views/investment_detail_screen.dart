import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "../../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../../reuseable/components/inactivity_wrapper.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";
import "../../../../../reuseable/utils/extensions/string_extension.dart";
import "../../../save_with_arm_detail/views/components/bullet_text.dart";
import "../../provider/seected_investment_provider.dart";
import "enter_investment_amount.dart";

class InvestmentDetailScreen extends ConsumerWidget {
  const InvestmentDetailScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final plan = ref.watch(selectedInvestmentProvider);

    return InactivityWrapper(
      child: Scaffold(
        appBar: AppBar(leading: const AppBarBackButton()),
        body: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          children: [
            // Chip(
            //   label: const Text("HIGH RISK"),
            //   backgroundColor: const Color(0xFFED2E7E).withOpacity(.1),
            //   labelStyle: context.textTheme.labelSmall?.copyWith(
            //     color: const Color(0xFFED2E7E),
            //     fontWeight: FontWeight.bold,
            //   ),
            // ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Text(
                plan.plan?.title ?? "",
                textAlign: TextAlign.center,
                style: context.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1B365D),
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Year to Date Returns: "),
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: const Color(0xFFEFF0F6),
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: const Color(0xFF8ADBC6)),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: Row(
                      children: [
                        AppSvgImage(AppAssets.investTrendIndicatorIcon),
                        Text(
                          " ${plan.plan?.subtitle ?? ''}",
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF06A77D),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Container(
            //   height: 50,
            //   padding: const EdgeInsets.symmetric(horizontal: 12),
            //   decoration: BoxDecoration(
            //     borderRadius: BorderRadius.circular(8),
            //     color: const Color(0xFFEEEEEE),
            //   ),
            //   child: const Row(
            //     mainAxisAlignment: MainAxisAlignment.center,
            //     children: [
            //       PriceText(text: "Bid Price:", price: "19.51"),
            //       VerticalDivider(),
            //       PriceText(text: "Offer Price:", price: "30.45"),
            //     ],
            //   ),
            // ),
            // const SizedBox(height: 16),
            AppSvgImage(AppAssets.graphImage, width: context.width),
            const SizedBox(height: 16),
            Text(
              "Fund Factsheet",
              style: context.textTheme.bodyLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              "Suitable for investors interested in increasing their capital over the long term.",
            ),
            const BulletText(
              "Invests in Equities (80%-100%) and Fixed income (0%-20%).",
            ),
            const BulletText(
              "Grow wealth long-term with returns above inflation.",
            ),
            const BulletText("Earn via capital growth and dividends."),
            BulletText(
              "Minimum investment is ₦${plan.plan?.amountRange?.minAmount.toString().formatMoney} top-up is ₦10,000.",
            ),
            const SizedBox(height: 40),
            AppElevatedButton(
              text: "Invest Now",
              onPressed: () =>
                  context.push(const InvestmentplanEnterAmountScreen()),
            ),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
}
