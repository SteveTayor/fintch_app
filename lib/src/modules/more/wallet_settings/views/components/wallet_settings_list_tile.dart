import "package:flutter/material.dart";

import "../../../../../configs/theme/app_colors.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "../../../../../reuseable/components/curved_box.dart";
import "../../../../../reuseable/utils/extensions/context.dart";

class WalletSettingsListTile extends StatelessWidget {
  const WalletSettingsListTile({
    required this.leadingIcon,
    required this.text,
    required this.subtitle,
    required this.onTap,
    this.padding = const EdgeInsets.all(16),
    super.key,
    this.trailing,
    this.backgroundColor,
  });

  final String leadingIcon;
  final String text;
  final String? subtitle;
  final Widget? trailing;
  final Color? backgroundColor;
  final EdgeInsetsGeometry padding;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return CurvedBox(
      textColor: AppColors.black,
      backgroundColor: backgroundColor ?? const Color(0xFFF7F7FC),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: Padding(
            padding: padding,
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
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          text,
                          style: TextStyle(
                            fontSize: context.textTheme.bodyLarge!.fontSize,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        if (subtitle != null)
                          Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Text(
                              subtitle!,
                              style: context.textTheme.labelSmall,
                            ),
                          ),
                      ],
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
