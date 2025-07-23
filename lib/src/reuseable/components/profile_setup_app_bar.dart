import "package:flutter/material.dart";

import "../../configs/theme/app_colors.dart";
import "../utils/extensions/context_extension.dart";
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
    this.extraWidget,
  });

  final int index;
  final String text;
  final String description;
  final double? toolBarHeight;
  final Widget? leading;
  final Widget? extraWidget;
  final void Function()? onBackPressed;

  @override
  Size get preferredSize => Size.fromHeight(toolBarHeight ?? 200);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      // automaticallyImplyLeading: false,
      leading: leading ??
          const AppBarBackButton(
            alignment: Alignment.topRight,
          ),
      leadingWidth: 0,
      toolbarHeight: toolBarHeight ?? 200,
      centerTitle: true,
      title: Padding(
        padding: const EdgeInsets.only(right: 0, left: 0),
        child: Column(
          children: [
            if (extraWidget != null) extraWidget!,
            const SizedBox(height: 30),
            LayoutBuilder(
              builder: (context, constraints) {
                return SizedBox(
                  width: double.infinity,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // AppSvgImage(
                        //   AppAssets.logo,
                        //   width: 40,
                        //   height: 40,
                        // ),
                        // ProfileSetupPageIndicator(index),
                        Container(
                          width: constraints.maxWidth,
                          padding: const EdgeInsets.only(
                            top: 15,
                            bottom: 2,
                            right: 8,
                            left: 8,
                          ),
                          child: Text(
                            text.toUpperCase(),
                            softWrap: true,
                            textAlign: TextAlign.center,
                            style: context.textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: AppColors.white,
                              fontSize: 18,
                              overflow: TextOverflow.clip,
                            ),
                          ),
                        ),
                        Container(
                          width: constraints.maxWidth,
                          padding: const EdgeInsets.only(
                            top: 10,
                            bottom: 16,
                            left: 23,
                            right: 23,
                          ),
                          child: Text(
                            description,
                            textAlign: TextAlign.center,
                            maxLines: 5,
                            style: context.textTheme.bodySmall?.copyWith(
                                color: AppColors.white, fontSize: 16),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
