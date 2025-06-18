import "package:flutter/material.dart";

import "../../configs/app_assets.dart";
import "../utils/extensions/context_extension.dart";
import "app_svg_image.dart";
import "buttons/app_bar_back_button.dart";

class ProfileSetupAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const ProfileSetupAppBar({
    required this.index,
    required this.text,
    required this.description,
    super.key,
    this.toolBarHeight,
    this.onBackPressed,
    this.leading,
  });

  final int index;
  final String text;
  final String description;
  final double? toolBarHeight;
  final Widget? leading;
  final void Function()? onBackPressed;

  @override
  Size get preferredSize => Size.fromHeight(toolBarHeight ?? 130);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      leading: leading ??
          const AppBarBackButton(
            alignment: Alignment.topRight,
          ),
      toolbarHeight: toolBarHeight ?? 130,
      centerTitle: true,
      title: Padding(
        padding: const EdgeInsets.only(right: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            AppSvgImage(
              AppAssets.logo,
              width: 40,
              height: 40,
            ),
            // ProfileSetupPageIndicator(index),
            Padding(
              padding: const EdgeInsets.only(top: 4, bottom: 2),
              child: Text(
                text.toUpperCase(),
                textAlign: TextAlign.center,
                style: context.textTheme.bodyLarge
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
            Text(
              description,
              textAlign: TextAlign.center,
              maxLines: 4,
              style: context.textTheme.bodySmall?.copyWith(),
            ),
          ],
        ),
      ),
    );
  }
}
