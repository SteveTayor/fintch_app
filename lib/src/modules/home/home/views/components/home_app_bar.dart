import "package:flutter/material.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../reuseable/components/app_svg_image.dart";

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: Center(
        child: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: AppSvgImage(
            AppAssets.dashboardProfileIcon,
            width: 40,
            height: 40,
            fit: BoxFit.cover,
          ),
        ),
      ),
      title: const Text(
        "Hello Zion!",
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      actions: [
        IconButton(
          onPressed: () {},
          icon: AppSvgImage(AppAssets.supportIcon),
        ),
        Padding(
          padding: const EdgeInsets.only(right: 8),
          child: IconButton(
            onPressed: () {},
            icon: AppSvgImage(AppAssets.notificationBellIcon),
          ),
        ),
      ],
    );
  }
}
