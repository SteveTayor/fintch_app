import "package:flutter/material.dart";

import "../../configs/theme/app_colors.dart";

class CurvedBox extends StatelessWidget {
  const CurvedBox({
    required this.child,
    super.key,
    this.backgroundColor,
    this.textColor,
    this.radius,
  });

  final Color? backgroundColor;
  final Color? textColor;
  final double? radius;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: backgroundColor ?? const Color(0xFF054B99),
        borderRadius: BorderRadius.circular(radius ?? 12),
      ),
      child: DefaultTextStyle(
        style: TextStyle(color: textColor ?? AppColors.white),
        child: child,
      ),
    );
  }
}
