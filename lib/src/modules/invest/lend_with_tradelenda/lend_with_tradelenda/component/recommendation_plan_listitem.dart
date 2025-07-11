import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/utils/extensions/context_extension.dart";
import "../../../save_with_arm/views/components/recommended_product_item.dart";
import "../../provider/lend_investment_provider.dart";
import "investment_prod_shimmers.dart";
import "investment_recommended_productItem.dart";

class InvestmentRecommendedPlansList extends ConsumerWidget {
  final bool isArm;

  const InvestmentRecommendedPlansList({super.key, required this.isArm});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(isArm ? armPlansProvider : lendPlansProvider);

    return state.when(
      data: (plans) {
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: 1 + plans.length, // show header + items
          itemBuilder: (ctx, i) {
            if (i == 0) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 24),
                child: Text(
                  "Recommended products",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: context.textTheme.headlineSmall!.fontSize! - 3,
                  ),
                ),
              );
            }
            final plan = plans[i - 1];
            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: InvestmentRecommendedProductItem(plan: plan),
            );
          },
        );
      },
      loading: () {
        // if (isArm) {
        // show skeleton list when saving with ARM
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: 3,
          itemBuilder: (_, i) => Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: const InvestmentRecommendedProductSkeleton(),
          ),
        );
      },
      // default loading
      //   return const Center(child: CircularProgressIndicator());
      // },
      error: (e, _) =>
          Center(child: Text('Error loading recommended products')),
    );
  }
}
