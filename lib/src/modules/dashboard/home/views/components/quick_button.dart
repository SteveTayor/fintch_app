import "package:flutter/material.dart";

import "../../../../../configs/theme/app_colors.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "../../../../../reuseable/utils/extensions/context.dart";

class QuickButton extends StatelessWidget {
  const QuickButton({
    required this.color,
    required this.text,
    required this.iconColor,
    required this.icon,
    this.onTap,
    super.key,
  });

  final Color color;
  final Color iconColor;
  final String icon;
  final String text;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () {},
            child: CircleAvatar(
              radius: 30,
              backgroundColor: color,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.white,
                    width: 4,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: AppSvgImage(
                    icon,
                    color: iconColor,
                    width: 22,
                    height: 22,
                  ),
                ),
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(
            text,
            maxLines: 3,
            textAlign: TextAlign.center,
            style: context.textTheme.labelMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: const Color(0xFF054B99),
            ),
          ),
        ),
      ],
    );
  }
}
