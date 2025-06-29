import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../save_with_arm/views/components/recommended_product_item.dart";
import "../../provider/lend_investment_provider.dart";
import "investment_recommended_productItem.dart";

class InvestmentRecommendedPlansList extends ConsumerWidget {
  final bool isArm;

  const InvestmentRecommendedPlansList({super.key, required this.isArm});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(isArm ? armPlansProvider : lendPlansProvider);

    return state.when(
      data: (plans) => ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: plans.length,
        itemBuilder: (context, index) {
          final plan = plans[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: InvestmentRecommendedProductItem(plan: plan),
          );
        },
      ),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Error loading plans')),
    );
  }
}
