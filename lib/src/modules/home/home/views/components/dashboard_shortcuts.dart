import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";
import "../../providers/home_provider.dart";
import "shortcut_button.dart";

class DashboardShortcuts extends ConsumerWidget {
  const DashboardShortcuts({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(homeProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              "Shortcuts",
              style: context.textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                ShortcutButton(
                  text: "Get Loan",
                  isLoan: true,
                  icon: AppAssets.getLoanShortcut,
                  onTap: provider.onGetLoan,
                ),
                ShortcutButton(
                  text: "Buy Airtime",
                  isLoan: false,
                  icon: AppAssets.buyAirtimeShortcut,
                  onTap: provider.onBuyAirtime,
                ),
                ShortcutButton(
                  text: "Buy Data",
                  isLoan: false,
                  icon: AppAssets.buyDataShortcut,
                  onTap: provider.onBuyData,
                ),
                ShortcutButton(
                  text: "Cable",
                  icon: AppAssets.cableTvShortcut,
                  isLoan: false,
                  onTap: provider.onBuyCableTv,
                ),
                ShortcutButton(
                  text: "Electricity",
                  isLoan: false,
                  icon: AppAssets.electricityShortcut,
                  onTap: provider.onPayElectricity,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
