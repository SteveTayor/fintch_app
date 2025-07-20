import "package:flutter/material.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../configs/theme/app_colors.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";
import "../../../../../reuseable/utils/extensions/date_time_extension.dart";
import "../../model/investment_item_model.dart";

class InvestmentOpportunityCard extends StatelessWidget {
  const InvestmentOpportunityCard({
    required this.investment,
    required this.onTap,
    super.key,
  });

  final InvestmentOpportunity investment;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              offset: const Offset(0, 1),
              blurRadius: 8,
              color: AppColors.black.withValues(alpha: 0.05),
            ),
          ],
        ),
        child: Row(
          children: [
            // Status Icon
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: _getStatusColor().withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: _getStatusIcon(),
              ),
            ),
            const SizedBox(width: 12),
            // Investment Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        investment.title,
                        style: context.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        investment.amount,
                        style: context.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        investment.type,
                        style: context.textTheme.bodySmall?.copyWith(
                          color: Colors.grey[600],
                        ),
                      ),
                      Text(
                        DateTime.parse(investment.time)
                            .formatTimeAndDateForList,
                        style: context.textTheme.bodySmall?.copyWith(
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _getStatusIcon() {
    switch (investment.status.toLowerCase()) {
      case 'active':
        return AppSvgImage(AppAssets.loanApprovedBox);
      case 'closed':
        return AppSvgImage(AppAssets.loanPendingBox);
      case 'pending':
        return AppSvgImage(AppAssets.loanPaidBox);
      default:
        return AppSvgImage(AppAssets.loanApprovedBox);
    }
  }

  Color _getStatusColor() {
    switch (investment.status.toLowerCase()) {
      case 'active':
        return const Color(0xFF4285F4); // Blue
      case 'closed':
        return const Color(0xFFEA4335); // Red
      case 'pending':
        return const Color(0xFF34A853); // Green
      default:
        return const Color(0xFF4285F4); // Blue
    }
  }
}
