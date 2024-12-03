import "package:flutter/material.dart";

import "../../../../../configs/theme/app_colors.dart";

class LoanActionChip extends StatelessWidget {
  const LoanActionChip({
    required this.text,
    required this.textColor,
    required this.onTap,
    super.key,
  });

  final String text;
  final Color textColor;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      padding: EdgeInsets.zero,
      label: Text(text),
      backgroundColor: AppColors.white,
      side: const BorderSide(
        color: Color(0xFFD9DBE9),
      ),
      labelStyle: TextStyle(
        color: textColor,
        fontWeight: FontWeight.bold,
      ),
      labelPadding: const EdgeInsets.symmetric(horizontal: 10),
      onPressed: onTap,
    );
  }
}
