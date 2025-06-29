import "package:flutter/material.dart";

import "../../../../../configs/theme/app_colors.dart";
import "../../../../../reuseable/components/app_svg_image.dart";

class DashboardPaymentChip extends StatelessWidget {
  const DashboardPaymentChip({
    required this.text,
    required this.backgroundColor,
    required this.iconColor,
    required this.onPressed,
    required this.icon,
    required this.textColor,
    super.key,
  });

  final String icon;
  final String text;
  final Color backgroundColor;
  final Color textColor;
  final Color iconColor;
  final void Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ActionChip(
        shape: const StadiumBorder(),
        side: BorderSide.none,
        backgroundColor: backgroundColor,
        onPressed: onPressed,
        label: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppSvgImage(
              icon,
              color: iconColor,
            ),
            const SizedBox(width: 10),
            Text(
              text,
              style: TextStyle(
                color: textColor ?? AppColors.white,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
