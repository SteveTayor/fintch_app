import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "../../../../../reuseable/utils/extensions/string_extension.dart";
import "../../providers/home_provider.dart";

class HomeAppBar extends ConsumerWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(homeProvider);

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
      title: Text(
        "Hello ${provider.userProfile.firstName!.capitalizeFirstLetter}!",
        style: const TextStyle(fontWeight: FontWeight.bold),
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
