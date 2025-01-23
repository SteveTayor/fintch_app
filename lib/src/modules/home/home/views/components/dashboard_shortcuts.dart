import "package:flutter/material.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";
import "shortcut_button.dart";

class DashboardShortcuts extends StatelessWidget {
  const DashboardShortcuts({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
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
          Row(
            children: [
              ShortcutButton(
                text: "Get Loan",
                icon: AppAssets.getLoanShortcut,
                onTap: () {},
              ),
              ShortcutButton(
                text: "Buy Airtime",
                icon: AppAssets.buyAirtimeShortcut,
                onTap: () {},
              ),
              ShortcutButton(
                text: "Buy Data",
                icon: AppAssets.buyDataShortcut,
                onTap: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }
}
