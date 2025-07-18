import "package:flutter/material.dart";

import "../../providers/loan_detail_data.dart";

// Row of loan detail items (for displaying multiple items side by side)

class LoanDetailRow extends StatelessWidget {
  final List<LoanDetailItemData> items;
  final bool showDivider;

  const LoanDetailRow({
    required this.items,
    super.key,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: items.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;

              return Padding(
                padding: EdgeInsets.only(
                  right: index < items.length - 1 ? 16 : 0,
                ),
                child: _LoanDetailItemCompact(
                  label: item.label,
                  value: item.value,
                  labelStyle: item.labelStyle,
                  valueStyle: item.valueStyle,
                ),
              );
            }).toList(),
          ),
          if (showDivider) const Divider(height: 24),
        ],
      ),
    );
  }
}

// Compact loan detail item for use in rows
class _LoanDetailItemCompact extends StatelessWidget {
  final String label;
  final String value;
  final TextStyle? labelStyle;
  final TextStyle? valueStyle;

  const _LoanDetailItemCompact({
    required this.label,
    required this.value,
    this.labelStyle,
    this.valueStyle,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        Text(
          label,
          style: labelStyle ??
              theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
                color: Colors.grey[600],
              ),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          textAlign: TextAlign.end,
          style: valueStyle ??
              theme.textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
      ],
    );
  }
}
