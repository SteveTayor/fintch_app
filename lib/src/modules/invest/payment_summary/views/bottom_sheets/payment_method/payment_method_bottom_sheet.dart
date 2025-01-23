import "package:flutter/material.dart";

import "../../../../../../configs/app_assets.dart";
import "../../../../../../configs/route_config.dart";
import "../../../../../../configs/theme/app_colors.dart";
import "../../../../../../reuseable/utils/extensions/context_extension.dart";
import "../../../../../more/wallet_settings/views/components/wallet_settings_list_tile.dart";
import "../../../../transaction_successful/views/transaction_successful_screen.dart";

class PaymentMethodBottomSheet extends StatelessWidget {
  const PaymentMethodBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 16),
          child: Text(
            "Select Payment Method",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: context.textTheme.headlineSmall!.fontSize! - 3,
            ),
          ),
        ),
        const Padding(
          padding: EdgeInsets.only(bottom: 32),
          child: Divider(),
        ),
        WalletSettingsListTile(
          leadingIcon: AppAssets.moreWalletIcon,
          title: "Card Payment",
          subtitle: "Make a payment with your debit card",
          backgroundColor: AppColors.white,
          padding: const EdgeInsets.all(8),
          onTap: () =>
              navigator.pushNamed(TransactionSuccessfulScreen.routeName),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Divider(),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: WalletSettingsListTile(
            leadingIcon: AppAssets.moreWalletIcon,
            title: "Pay With Wallet",
            subtitle: "Make payment from your wallet",
            backgroundColor: AppColors.white,
            padding: const EdgeInsets.all(8),
            onTap: () =>
                navigator.pushNamed(TransactionSuccessfulScreen.routeName),
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Divider(),
        ),
        WalletSettingsListTile(
          leadingIcon: AppAssets.moreWalletIcon,
          title: "Pay with bank",
          subtitle: "Make a transfer from your bank account",
          backgroundColor: AppColors.white,
          padding: const EdgeInsets.all(8),
          onTap: () =>
              navigator.pushNamed(TransactionSuccessfulScreen.routeName),
        ),
      ],
    );
  }
}
