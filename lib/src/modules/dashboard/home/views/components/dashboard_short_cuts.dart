import "package:flutter/material.dart";

import "../../../../../configs/app_assets.dart";
import "shortcut_button.dart";

class DashboardShortCuts extends StatelessWidget {
  const DashboardShortCuts({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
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
    );
  }
}
