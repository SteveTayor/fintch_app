import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";
import "../../../../more/wallet_settings/views/components/wallet_settings_list_tile.dart";
import "../../providers/home_provider.dart";

class MakeTransferDialog extends ConsumerWidget {
  const MakeTransferDialog({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(homeProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 8, bottom: 16),
            child: Text(
              "Select Transfer Type",
              textAlign: TextAlign.center,
              style: context.textTheme.titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          const Divider(),
          WalletSettingsListTile(
            padding: EdgeInsets.zero,
            leadingIcon: AppAssets.transferWalletIcon,
            title: "Transfer to Trade Lenda wallet",
            subtitle: "Make transfer to other trade Lenda wallets",
            leadingPadding: EdgeInsets.zero,
            titleFontSize: context.textTheme.bodyMedium!.fontSize,
            subtitleFontSize: context.textTheme.bodySmall!.fontSize! - 2,
            onTap: () => provider.onTransferToBank(isIntra: true),
          ),
          const Divider(),
          WalletSettingsListTile(
            padding: EdgeInsets.zero,
            leadingIcon: AppAssets.accountIcon,
            title: "Transfer to bank",
            subtitle: "Make transfer to other bank accounts",
            leadingPadding: EdgeInsets.zero,
            titleFontSize: context.textTheme.bodyMedium!.fontSize,
            onTap: () => provider.onTransferToBank(isIntra: false),
          ),
        ],
      ),
    );
  }
}
