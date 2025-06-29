import "package:flutter/material.dart";

import "../../../../../configs/theme/app_colors.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";

class DashboardPaymentButton extends StatelessWidget {
  const DashboardPaymentButton({
    required this.icon,
    required this.text,
    required this.onPressed,
    super.key,
  });

  final String icon;
  final String text;
  final void Function() onPressed;

  @override
  Widget build(BuildContext context) {
    const base = 40.0;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Container(
        width: base + 50,
        height: base + 50,
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFFD9DBE9)),
          borderRadius: BorderRadius.circular(10),
          color: const Color(0xFFF7F7FC),
          boxShadow: [
            BoxShadow(
              offset: const Offset(3, 3),
              blurRadius: 10,
              color: AppColors.black.withValues(alpha: .2),
            ),
          ],
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: BorderRadius.circular(10),
            onTap: onPressed,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AppSvgImage(
                  icon,
                  width: base,
                  height: base,
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    text,
                    style: TextStyle(
                      fontSize: context.textTheme.labelSmall!.fontSize! - 1,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF054B99),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
