import "package:flutter/material.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../configs/theme/app_colors.dart";
import "../../../../../reuseable/components/app_svg_image.dart";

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
    return Column(
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            color: AppColors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                offset: const Offset(3, 4),
                blurRadius: 10,
                color: AppColors.black.withOpacity(.2),
              ),
            ],
          ),
          child: AppSvgImage(AppAssets.getLoanShortcut),
        ),
        Text(text),
      ],
    );
  }
}
