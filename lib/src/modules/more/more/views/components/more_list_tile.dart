import "package:flutter/material.dart";

import "../../../../../configs/theme/app_colors.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "../../../../../reuseable/components/curved_box.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";

class MoreListTile extends StatelessWidget {
  const MoreListTile({
    required this.leadingIcon,
    required this.text,
    required this.onTap,
    super.key,
    this.trailing,
  });

  final String leadingIcon;
  final String text;
  final Widget? trailing;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return CurvedBox(
      textColor: AppColors.black,
      backgroundColor: const Color(0xFFF7F7FC),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: AppSvgImage(leadingIcon),
                    ),
                    Text(
                      text,
                      style: TextStyle(
                        fontSize:
                            context.textTheme.headlineSmall!.fontSize! - 4,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                if (trailing != null)
                  trailing!
                else
                  const Icon(
                    Icons.arrow_forward_ios,
                    size: 20,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
