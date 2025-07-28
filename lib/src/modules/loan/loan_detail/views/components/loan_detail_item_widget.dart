import "package:flutter/material.dart";

// Single loan detail item (vertical layout)
class LoanDetailItem extends StatelessWidget {
  final String label;
  final String value;
  final Widget? trailing;
  final TextStyle? labelStyle;
  final TextStyle? valueStyle;
  final bool showDivider;

  const LoanDetailItem({
    required this.label,
    required this.value,
    super.key,
    this.trailing,
    this.labelStyle,
    this.valueStyle,
    this.showDivider = true,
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
            label,
            style: labelStyle ??
                theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                  color: Colors.grey[600],
                ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  value,
                  style: valueStyle ??
                      theme.textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ),
              if (trailing != null) trailing!,
            ],
          ),
          if (showDivider) const Divider(height: 24),
        ],
      ),
    );
  }
}
