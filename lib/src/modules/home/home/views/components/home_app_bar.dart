import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../configs/route_config.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";
import "../../../../../reuseable/utils/extensions/string_extension.dart";
import "../../../../more/more/views/tawk_view.dart";
import "../../../pay_bills/views/components/transaction_success_screen.dart";
import "../../providers/home_provider.dart";

class HomeAppBar extends ConsumerWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // final provider = ref.read(homeProvider);
    final provider = ref.watch(homeProvider);

    return AppBar(
      leading: Center(
        child: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: InkWell(
            onTap: provider.onProfileAvatar,
            child: AppSvgImage(
              AppAssets.dashboardProfileIcon,
              width: 40,
              height: 40,
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
      title: FittedBox(
        child: Text(
          "Hello ${provider.userProfile?.firstName!.capitalizeFirstLetter}!",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: context.textTheme.bodyLarge!.fontSize! + 2,
          ),
        ),
      ),
      actions: [
        IconButton(
          onPressed: () {
            navigator.pushNamed(TawkChatScreen.routeName);
          },
          icon: AppSvgImage(AppAssets.supportIcon),
        ),
        Padding(
          padding: const EdgeInsets.only(right: 8),
          child: IconButton(
            onPressed: () {
              navigator.pushNamed(
                BillTransactionSuccessScreen.routeName,
                // (route) => false,
                arguments: {
                  "token": "2718902137872112",
                },
              );
            },
            icon: AppSvgImage(AppAssets.notificationBellIcon),
          ),
        ),
      ],
    );
  }
}
