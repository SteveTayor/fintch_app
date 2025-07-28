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
    final hasCustomLeading = leading != null;
    return AppBar(
      automaticallyImplyLeading: false,
      // leading: leading ??
      //     const AppBarBackButton(
      //       alignment: Alignment.topRight,
      //     ),
      // leadingWidth: hasCustomLeading ? 60 : 0,
      toolbarHeight: toolBarHeight ?? 200,
      centerTitle: true,
      flexibleSpace: SafeArea(
        child: Stack(
          children: [
            // 1) Your full‑width decorated box in the center:
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  if (extraWidget != null) extraWidget!,
                  const SizedBox(height: 30),
                  Expanded(
                    child: LayoutBuilder(
                      builder: (ctx, bounds) => SizedBox(
                        width: double.infinity,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: bounds.maxWidth,
                                padding: const EdgeInsets.symmetric(
                                    vertical: 8, horizontal: 16),
                                child: Text(
                                  text.toUpperCase(),
                                  textAlign: TextAlign.center,
                                  style: context.textTheme.bodyLarge?.copyWith(
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.white,
                                    fontSize: 18,
                                  ),
                                ),
                              ),
                              Container(
                                width: bounds.maxWidth,
                                padding: const EdgeInsets.symmetric(
                                    vertical: 8, horizontal: 16),
                                child: Text(
                                  description,
                                  textAlign: TextAlign.center,
                                  style: context.textTheme.bodySmall?.copyWith(
                                    color: AppColors.white,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // 2) The back button, positioned in the standard AppBar inset:

            Positioned(
              left: 0,
              top: 0,
              bottom: 0,
              child: leading ??
                  AppBarBackButton(
                    alignment: Alignment.topRight,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
