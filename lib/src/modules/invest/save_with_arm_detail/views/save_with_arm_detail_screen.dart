import "package:flutter/material.dart";

import "../../../../configs/app_assets.dart";
import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/app_svg_image.dart";
import "../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../reuseable/utils/extensions/context_extension.dart";
import "../../enter_amount/views/enter_amount_screen.dart";
import "components/bullet_text.dart";
import "components/price_text.dart";

/// reuseable route
class SaveWithArmDetailScreen extends StatelessWidget {
  // static const routeName = "/save_with_arm_detail";
  const SaveWithArmDetailScreen(this.title, {super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const AppBarBackButton(),
      ),
      body: ListView(
        children: [
          Chip(
            padding: EdgeInsets.zero,
            labelPadding: const EdgeInsets.symmetric(horizontal: 8),
            visualDensity: VisualDensity.compact,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            shape: const StadiumBorder(),
            side: BorderSide.none,
            backgroundColor: const Color(0xFFED2E7E).withValues(alpha: .1),
            label: const Text("HIGH RISK"),
            labelStyle: context.textTheme.labelSmall?.copyWith(
              color: const Color(0xFFED2E7E),
              fontWeight: FontWeight.bold,
              fontSize: context.textTheme.labelSmall!.fontSize! - 2,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 6, bottom: 6),
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: context.textTheme.headlineSmall!.fontSize! - 4,
                color: const Color(0xFF1B365D),
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text("Year to Date Returns: "),
              DecoratedBox(
                decoration: BoxDecoration(
                  color: const Color(0xFFEFF0F6),
                  borderRadius: const BorderRadius.all(Radius.circular(2)),
                  border: Border.all(color: const Color(0xFF8ADBC6)),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AppSvgImage(AppAssets.investTrendIndicatorIcon),
                      const Text(
                        " 12.25%",
                        style: TextStyle(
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
          Padding(
            padding: const EdgeInsets.only(left: 32, right: 32, top: 12),
            child: Center(
              child: Container(
                height: 50,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: const Color(0xFFEEEEEE),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    PriceText(text: "Bid Price:", price: "19.51"),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 8),
                      child: VerticalDivider(
                        color: Color(0xFFF7F7FC),
                      ),
                    ),
                    PriceText(text: "Offer Price:", price: "30.45"),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: AppSvgImage(
              AppAssets.graphImage,
              width: context.width,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  "Fund Factsheet",
                  style: context.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(top: 4, bottom: 12),
                  child: Text(
                    "Suitable for investors interested in increasing their "
                    "capital over the long term to meet needs such as "
                    "education funding, property acquisition or leaving a "
                    "legacy for loved ones amongst others.",
                  ),
                ),
                const BulletText(
                  "Invests in Equities (80%-100%) and Fixed income "
                  "securities (0%-20%) respectively.",
                ),
                const BulletText(
                  "Grow your wealth over the long term with returns above "
                  "inflation.",
                ),
                const BulletText(
                  "Earn multiple returns through capital growth "
                  "and dividends.",
                ),
                const BulletText(
                  "Minimum initial investment is N50,000; minimum additional "
                  "investment is N10,000.",
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16, right: 16, top: 48),
            child: AppElevatedButton(
              text: "Invest Now",
              onPressed: () => navigator.pushNamed(EnterAmountScreen.routeName),
            ),
          ),
          const SizedBox(height: 50),
        ],
      ),
    );
  }
}
