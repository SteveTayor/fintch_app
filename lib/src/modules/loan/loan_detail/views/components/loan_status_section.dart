// Status section component
import "package:flutter/material.dart";

import "../../../../../reuseable/utils/extensions/date_time_extension.dart";

class LoanStatusSection extends StatelessWidget {
  final String status;
  final Color statusColor;
  final bool showCheckIcon;

  const LoanStatusSection({
    required this.status,
    required this.statusColor,
    super.key,
    this.showCheckIcon = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Status",
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: statusColor,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                status,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: statusColor,
                ),
              ),
              if (showCheckIcon) ...[
                const SizedBox(width: 8),
                Icon(
                  Icons.check_circle,
                  color: statusColor,
                  size: 20,
                ),
              ],
            ],
          ),
          const Divider(height: 24),
        ],
      ),
    );
  }
}

// Payback dates section component
class PaybackDatesSection extends StatelessWidget {
  final List<DateTime> paybackDates;

  const PaybackDatesSection({
    required this.paybackDates,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Payback Dates",
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          ...paybackDates.map(
            (date) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 2),
              child: Row(
                children: [
                  Container(
                    width: 4,
                    height: 4,
                    decoration: const BoxDecoration(
                      color: Colors.black,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    date.formatDateForUser,
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(
            height: 45,
          ),
          const Divider(),
          const SizedBox(
            height: 45,
          ),
        ],
      ),
    );
  }
}
