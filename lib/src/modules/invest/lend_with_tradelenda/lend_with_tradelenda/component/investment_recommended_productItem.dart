import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";
import "../../model/investment_plan_model.dart";
import "../../provider/seected_investment_provider.dart";
import "../views/investment_detail_screen.dart";

class InvestmentRecommendedProductItem extends ConsumerWidget {
  const InvestmentRecommendedProductItem({
    required this.plan,
    super.key,
  });

  final InvestmentPlan plan;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFDBD9E9)),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: () {
          ref.read(selectedInvestmentProvider.notifier).selectPlan(plan);
          context.push(const InvestmentDetailScreen());
        },
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Icon - fixed width
              AppSvgImage(
                AppAssets.investChartIcon,
                width: 42,
                height: 42,
              ),
              const SizedBox(width: 12),
              // Content section - takes available space
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      plan.title,
                      style: context.textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        RotatedBox(
                          quarterTurns: plan.trendDirectionIsUp ? 0 : 2,
                          child: AppSvgImage(
                            AppAssets.investTrendIndicatorIcon,
                            color: plan.trendDirectionIsUp
                                ? null
                                : const Color(0xFFED2E7E),
                          ),
                        ),
                        const SizedBox(width: 7),
                        Flexible(
                          child: Text(
                            plan.subtitle,
                            style: context.textTheme.bodySmall?.copyWith(
                              color: plan.trendDirectionIsUp
                                  ? const Color(0xFF06A77D)
                                  : const Color(0xFFED2E7E),
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              // Amount section - flexible width that can wrap
              Flexible(
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    "₦${plan.amount}",
                    // 'agshjgujwah8oqiwheoihjqidbwqkjbdjhbadsjhbjsabhjabsvbdjabdjhb', // Your test text
                    style: context.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.right,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
