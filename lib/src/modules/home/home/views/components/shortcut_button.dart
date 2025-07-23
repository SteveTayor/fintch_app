import "package:flutter/material.dart";

import "../../../../../configs/theme/app_colors.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";

class ShortcutButton extends StatelessWidget {
  const ShortcutButton({
    required this.text,
    required this.icon,
    required this.onTap,
    super.key,
  });

  final String text;
  final String icon;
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
                    offset: const Offset(3, 4),
                    blurRadius: 10,
                    color: AppColors.black.withValues(alpha: .2),
                  ),
                ],
              ),
              child: AppSvgImage(
                icon,
                width: 60,
                height: 60,
                fit: BoxFit.fill,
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
