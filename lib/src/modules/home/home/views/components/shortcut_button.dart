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
            Container(
              height: 60,
              width: 60,
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Color(0xFFEFF0F6),
                // color: AppColors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    offset: const Offset(3, 4),
                    blurRadius: 10,
                    color: AppColors.black.withValues(alpha: .2),
                  ),
                ],
              ),
              child: Container(
                padding: EdgeInsets.all(2),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  shape: BoxShape.circle,
                ),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    shape: BoxShape.circle,
                  ),
                  child: AppSvgImage(
                    icon,
                    width: 20,
                    height: 20,
                    fit: BoxFit.none,
                  ),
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
