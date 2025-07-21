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

              return Expanded(
                flex: _calculateFlex(item.value),
                child: Padding(
                  padding: EdgeInsets.only(
                    right: index < items.length - 1 ? 16 : 5,
                  ),
                  child: _LoanDetailItemCompact(
                    label: item.label,
                    value: item.value,
                    labelStyle: item.labelStyle,
                    valueStyle: item.valueStyle,
                    textAlign: item.textAlign,
                  ),
                ),
              );
            }).toList(),
          ),
          if (showDivider) const Divider(height: 24),
        ],
      ),
    );
  }

  // Calculate flex based on content length for better space distribution
  int _calculateFlex(String value) {
    if (value.length > 20) return 3;
    if (value.length > 10) return 2;
    return 1;
  }
}

// Compact loan detail item for use in rows
class _LoanDetailItemCompact extends StatelessWidget {
  final String label;
  final String value;
  final TextStyle? labelStyle;
  final TextStyle? valueStyle;
  final TextAlign? textAlign;

  const _LoanDetailItemCompact({
    required this.label,
    required this.value,
    this.labelStyle,
    this.valueStyle,
    this.textAlign = TextAlign.start,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start, // Align to start for better layout
      children: [
        Text(
          label,
          style: labelStyle ??
              theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
                color: Colors.grey[600],
              ),
          overflow: TextOverflow.ellipsis,
          maxLines: 2,
          textAlign: textAlign,
        ),
        const SizedBox(height: 8),
        Text(value,
            style: valueStyle ??
                theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
            maxLines: 2,
            textAlign:
                textAlign // Changed from end to start for better clipping
            ),
      ],
    );
  }
}
