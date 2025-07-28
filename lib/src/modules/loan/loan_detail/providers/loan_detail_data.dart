import "package:flutter/material.dart";

class LoanDetailItemData {
  final String label;
  final String value;
  final TextStyle? labelStyle;
  final TextStyle? valueStyle;
  final TextAlign? textAlign;

  const LoanDetailItemData({
    required this.label,
    required this.value,
    this.labelStyle,
    this.valueStyle,
    this.textAlign,
  });
}

class MoreActionItem {
  final String title;
  final IconData? icon;
  final VoidCallback? onTap;
  final bool isDestructive;

  const MoreActionItem({
    required this.title,
    this.icon,
    this.onTap,
    this.isDestructive = false,
  });
}
