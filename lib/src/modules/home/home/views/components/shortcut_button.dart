import "package:flutter/material.dart";

import "../../../../../configs/theme/app_colors.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";

class ShortcutButton extends StatelessWidget {
  ShortcutButton({
    required this.text,
    required this.icon,
    required this.onTap,
    required this.isLoan,
    super.key,
  });

  final String text;
  final String icon;
  bool isLoan = false;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                color: AppColors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    offset: const Offset(1, 2),
                    blurRadius: 5,
                    color: AppColors.black.withValues(alpha: .1),
                  ),
                ],
              ),
              child: FittedBox(
                alignment: Alignment.bottomCenter,
                child: AppSvgImage(
                  icon,
                  width: 60,
                  height: 60,
                  fit: BoxFit.fill,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                text,
                style: TextStyle(
                  // fontWeight: FontWeight.bold,
                  fontSize: context.textTheme.bodySmall!.fontSize!,
                  color: const Color(0xFF054B99),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
