import "package:flutter/material.dart";

import "../../../../../configs/theme/app_colors.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "../../../../../reuseable/components/curved_box.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";

class WalletSettingsListTile extends StatelessWidget {
  const WalletSettingsListTile({
    required this.leadingIcon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.padding = const EdgeInsets.all(16),
    super.key,
    this.trailing,
    this.backgroundColor,
    this.titleFontSize,
    this.subtitleFontSize,
    this.leadingPadding,
  });

  final String leadingIcon;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final Color? backgroundColor;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry? leadingPadding;
  final double? titleFontSize;
  final double? subtitleFontSize;
  final void Function()? onTap;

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
                      padding:
                          leadingPadding ?? const EdgeInsets.only(right: 12),
                      child: AppSvgImage(leadingIcon),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: TextStyle(
                            fontSize: titleFontSize ??
                                context.textTheme.bodyLarge!.fontSize,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        if (subtitle != null)
                          Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Text(
                              subtitle!,
                              softWrap: true,
                              style: TextStyle(
                                overflow: TextOverflow.clip,
                                fontSize: subtitleFontSize ??
                                    context.textTheme.labelSmall!.fontSize,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
                if (trailing != null)
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: trailing!,
                    ),
                  )
                else
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: const Icon(
                        Icons.arrow_forward_ios,
                        size: 20,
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
