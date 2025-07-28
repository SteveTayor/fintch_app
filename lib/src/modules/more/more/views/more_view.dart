import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/app_assets.dart";
import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/app_svg_image.dart";
import "../../../../reuseable/components/inactivity_wrapper.dart";
import "../../../../reuseable/utils/extensions/context_extension.dart";
import "../../../profiles/complete_your_profile/views/complete_your_profile_screen.dart";
import "../../../profiles/identity_verification/views/identity_verification_screen.dart";
import "../../security/views/security_screen.dart";
import "../../wallet_settings/views/wallet_settings_screen.dart";
import "../provider/more_provider.dart";
import "components/more_list_tile.dart";
import "components/my_account_box.dart";

class MoreView extends ConsumerWidget {
  const MoreView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return InactivityWrapper(
      child: Scaffold(
        body: ListView(
          padding: const EdgeInsets.only(left: 16, top: 64, right: 16),
          children: [
            const MyAccountBox(),
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: MoreListTile(
                leadingIcon: AppAssets.moreWalletIcon,
                text: "Wallet",
                onTap: () =>
                    navigator.pushNamed(WalletSettingsScreen.routeName),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: MoreListTile(
                leadingIcon: AppAssets.moreSecurityIcon,
                text: "Security",
                onTap: () => navigator.pushNamed(SecurityScreen.routeName),
              ),
            ),
            MoreListTile(
              leadingIcon: AppAssets.moreProfileIcon,
              text: "Profile",
              onTap: () =>
                  navigator.pushNamed(CompleteYourProfileScreen.routeName),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: MoreListTile(
                leadingIcon: AppAssets.moreSupportIcon,
                text: "Support",
                onTap: () => ref.read(moreProvider).onSupportPressed(),
              ),
            ),
            // MoreListTile(
            //   leadingIcon: AppAssets.moreThemeIcon,
            //   text: "Dark Mode",
            //   trailing: Switch(
            //     value: false,
            //     materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            //     onChanged: (v) {},
            //   ),
            //   onTap: () {},
            // ),
            Padding(
              padding: const EdgeInsets.only(top: 64),
              child: Center(
                child: TextButton.icon(
                  onPressed: () => ref.read(moreProvider).performLogout(),
                  style: TextButton.styleFrom(
                    foregroundColor: const Color(0xFFED2E39),
                    textStyle: TextStyle(
                      fontSize: context.textTheme.headlineSmall!.fontSize! - 5,
                      // fontWeight: FontWeight.bold,
                    ),
                  ),
                  icon: AppSvgImage(AppAssets.logoutIcon),
                  label: const Text("Sign out"),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
