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
      leading: AppSvgImage(AppAssets.dashboardProfileIcon),
      title: const Text("Hello Zion!"),
      actions: [
        IconButton(
          onPressed: () {},
          icon: AppSvgImage(AppAssets.supportIcon),
        ),
        IconButton(
          onPressed: () {},
          icon: AppSvgImage(AppAssets.notificationBellIcon),
        ),
      ],
    );
  }
}
