import "package:flutter/material.dart";
import "package:flutter/services.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";
import "../../../../../reuseable/utils/show_text.dart";
import "../../../../more/wallet_settings/views/components/wallet_settings_list_tile.dart";

class FundWalletDialog extends StatelessWidget {
  const FundWalletDialog(this.accountNumber, {super.key});

  final String accountNumber;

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
            titleFontSize: context.textTheme.bodySmall!.fontSize,
            trailing: Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Text(
                "VFD",
                style: context.textTheme.bodyMedium,
              ),
            ),
            onTap: null,
          ),
          const Divider(),
          WalletSettingsListTile(
            padding: EdgeInsets.zero,
            leadingIcon: AppAssets.accountIcon,
            title: "Account Number:",
            subtitle: null,
            leadingPadding: EdgeInsets.zero,
            titleFontSize: context.textTheme.bodySmall!.fontSize,
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  accountNumber,
                  style: context.textTheme.bodyMedium,
                ),
                IconButton(
                  onPressed: () async {
                    await Clipboard.setData(ClipboardData(text: accountNumber));
                    showText("Copied");
                  },
                  icon: const Icon(Icons.copy_outlined),
                ),
              ],
            ),
            onTap: null,
          ),
        ],
      ),
    );
  }
}
