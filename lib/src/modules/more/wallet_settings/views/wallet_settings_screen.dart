import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/app_assets.dart";
import "../../../../configs/theme/app_colors.dart";
import "../../../../reuseable/components/app_svg_image.dart";
import "../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../reuseable/components/curved_box.dart";
import "../../../../reuseable/components/inactivity_wrapper.dart";
import "../../../../reuseable/utils/extensions/context_extension.dart";
import "../../../../reuseable/utils/extensions/num_extension.dart";
import "../../../../reuseable/utils/extensions/string_extension.dart";
import "../../../home/home/providers/home_provider.dart";
import "../provider/wallet_settings_provider.dart";
import "components/wallet_settings_list_tile.dart";

class WalletSettingsScreen extends ConsumerWidget {
  static const routeName = "/wallet_settings";
  const WalletSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(homeProvider);
    final prov = ref.read(walletSettingsProvider);
    return InactivityWrapper(
      child: Scaffold(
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
                onPressed: () => prov.onSupportTap,
              ),
            ),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 22),
              child: SizedBox(
                height: context.height * .27,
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
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 8),
                                  child: Text(
                                    "Hello ${provider.userProfile?.firstName!.capitalizeFirstLetter}",
                                  ),
                                ),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      provider.wallet!.data!.wallet
                                          .walletIdAccountNumber,
                                    ),
                                    const SizedBox(width: 5),
                                    IconButton(
                                      onPressed: () => prov.copyAccountNumber(
                                        provider.wallet!.data!.wallet
                                            .walletIdAccountNumber,
                                      ),
                                      icon: const Icon(Icons.copy),
                                      color: AppColors.white,
                                      iconSize: 18,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "₦${provider.wallet?.data!.wallet.dailyTransactionLimit.toMoneyFormat}",
                            ),
                            Text(
                              "₦${provider.wallet?.data!.wallet.transactionLimit.toMoneyFormat} ",
                            ),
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
                onTap: prov.onLimitIncreaseTap,
              ),
            ),
            // Padding(
            //   padding: const EdgeInsets.only(top: 32),
            //   child: WalletSettingsListTile(
            //     leadingIcon: AppAssets.walletUpgradeIcon,
            //     title: "Upgrade For Business",
            //     subtitle: "Upgrade for business or personal use",
            //     onTap: () => prov.onUpgradeForBusiness(),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
