import "package:flutter/material.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";
import "../../../save_with_arm_detail/views/save_with_arm_detail_screen.dart";

class RecommendedProductItem extends StatelessWidget {
  const RecommendedProductItem({
    required this.title,
    required this.subtitle,
    required this.amount,
    this.trendDirectionisUp = true,
    super.key,
  });

  final String title;
  final String subtitle;
  final String amount;
  final bool trendDirectionisUp;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFDBD9E9)),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: () => context.push(SaveWithArmDetailScreen(title)),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Align(
                    alignment: Alignment.topCenter,
                    child: AppSvgImage(
                      AppAssets.investChartIcon,
                      width: 42,
                      height: 42,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: context.textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          RotatedBox(
                            quarterTurns: trendDirectionisUp ? 0 : 2,
                            child: AppSvgImage(
                              AppAssets.investTrendIndicatorIcon,
                              color: trendDirectionisUp
                                  ? null
                                  : const Color(0xFFED2E7E),
                            ),
                          ),
                          const SizedBox(width: 7),
                          Text(
                            subtitle,
                            style: context.textTheme.bodySmall?.copyWith(
                              color: trendDirectionisUp
                                  ? const Color(0xFF06A77D)
                                  : const Color(0xFFED2E7E),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
              Text("₦$amount"),
            ],
          ),
        ),
      ),
    );
  }
}
