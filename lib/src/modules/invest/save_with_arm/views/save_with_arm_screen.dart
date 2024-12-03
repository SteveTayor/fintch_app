import "package:flutter/material.dart";

import "../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../reuseable/utils/extensions/context.dart";
import "components/recommended_product_item.dart";

class SaveWithArmScreen extends StatelessWidget {
  static const routeName = "/save_with_arm";
  const SaveWithArmScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const AppBarBackButton(),
        centerTitle: true,
        title: const Text(
          "Save with ARM",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.only(left: 16, right: 16, top: 24),
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 24),
            child: Text(
              "Recommended products",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: context.textTheme.headlineSmall!.fontSize! - 3,
              ),
            ),
          ),
          RecommendedProductItem(
            title: "Money Market Fund",
            subtitle: "17% ANNUAL",
            amount: "10,000.00",
            onTap: () {},
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: RecommendedProductItem(
              title: "Discovery Balanced Fund",
              subtitle: "17% ANNUAL",
              amount: "10,000.00",
              onTap: () {},
            ),
          ),
          RecommendedProductItem(
            title: "Aggressive Growth Fund",
            subtitle: "5% ANNUAL",
            amount: "10,000.00",
            trendDirectionisUp: false,
            onTap: () {},
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: RecommendedProductItem(
              title: "Eurobond Fund",
              subtitle: "5% ANNUAL",
              amount: "10,000.00",
              onTap: () {},
            ),
          ),
          RecommendedProductItem(
            title: "Fixed Income Fund",
            subtitle: "5% ANNUAL",
            amount: "10,000.00",
            onTap: () {},
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: RecommendedProductItem(
              title: "Short-Term Bond Fund",
              subtitle: "5% ANNUAL",
              amount: "10,000.00",
              onTap: () {},
            ),
          ),
        ],
      ),
    );
  }
}
