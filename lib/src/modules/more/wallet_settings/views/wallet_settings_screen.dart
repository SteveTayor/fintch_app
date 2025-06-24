import "package:flutter/material.dart";

import "../../../../configs/app_assets.dart";
import "../../../../configs/theme/app_colors.dart";
import "../../../../reuseable/components/app_svg_image.dart";
import "../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../reuseable/components/curved_box.dart";
import "../../../../reuseable/utils/extensions/context_extension.dart";
import "../../../../reuseable/utils/show_lenda_dialog.dart";
import "components/wallet_settings_list_tile.dart";
import "dialogs/limit_increase_dialog.dart";

class WalletSettingsScreen extends StatelessWidget {
  static const routeName = "/wallet_settings";
  const WalletSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const AppBarBackButton(),
        centerTitle: true,
        title: const Text(
          "WALLET SETTINGS",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: IconButton(
              icon: AppSvgImage(AppAssets.headphoneIcon),
              onPressed: () {},
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 32),
            child: SizedBox(
              height: context.height * .23,
              child: CurvedBox(
                backgroundColor: const Color(0xFF376FAD),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 20, 24, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "PERSONAL ACCOUNT",
                            style: TextStyle(
                              fontSize: context.textTheme.bodyLarge!.fontSize,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const CircleAvatar(
                            radius: 10,
                            backgroundColor: Color(0xFF7BFA3F),
                          ),
                        ],
                      ),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: DefaultTextStyle(
                          style: TextStyle(
                            fontSize: context.textTheme.bodyLarge!.fontSize,
                          ),
                          child: const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Padding(
                                padding: EdgeInsets.only(bottom: 8),
                                child: Text("Hello Zion"),
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text("0123456789"),
                                  SizedBox(width: 5),
                                  Icon(
                                    Icons.copy,
                                    color: AppColors.white,
                                    size: 18,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("₦100,000.00 "),
                          Text("₦50,000.00 "),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 32),
            child: WalletSettingsListTile(
              leadingIcon: AppAssets.walletLimitIcon,
              title: "Limit Increase",
              subtitle: "Request for transaction limit increase",
              onTap: () => showLendaDialog(dialog: const LimitIncreaseDialog()),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 32),
            child: WalletSettingsListTile(
              leadingIcon: AppAssets.walletUpgradeIcon,
              title: "Upgrade For Business",
              subtitle: "Upgrade for business or personal use",
              onTap: () {},
            ),
          ),
        ],
      ),
    );
  }
}
