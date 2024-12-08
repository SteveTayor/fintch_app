import "package:flutter/material.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../reuseable/components/buttons/app_dropdown_button.dart";
import "../../../../../reuseable/utils/extensions/context.dart";
import "../../../../more/wallet_settings/views/components/wallet_settings_list_tile.dart";

class FundWalletDialog extends StatelessWidget {
  const FundWalletDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              "Fund Wallet",
              textAlign: TextAlign.center,
              style: context.textTheme.titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 16, bottom: 8),
            child: Text(
              "Transfer money to the account details below "
              "to fund your account",
              textAlign: TextAlign.center,
              style: context.textTheme.bodySmall,
            ),
          ),
          const Divider(),
          WalletSettingsListTile(
            padding: EdgeInsets.zero,
            leadingIcon: AppAssets.bankIcon,
            title: "Bank Name:",
            subtitle: null,
            leadingPadding: EdgeInsets.zero,
            titleFontSize: context.textTheme.bodyMedium!.fontSize,
            trailing: AppDropdownButton(
              value: "VFD",
              items: const ["VFD", "9 Payment Service Bank"],
              onChanged: (v) {},
              style: context.textTheme.bodySmall
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            onTap: null,
          ),
          const Divider(),
          WalletSettingsListTile(
            padding: EdgeInsets.zero,
            leadingIcon: AppAssets.accountIcon,
            title: "Bank Name:",
            subtitle: null,
            leadingPadding: EdgeInsets.zero,
            titleFontSize: context.textTheme.bodyMedium!.fontSize,
            trailing: Text(
              "0123456789",
              style: context.textTheme.bodySmall
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            onTap: null,
          ),
        ],
      ),
    );
  }
}
