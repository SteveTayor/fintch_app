import "package:flutter/material.dart";

import "../../../../configs/app_assets.dart";
import "../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../reuseable/components/inactivity_wrapper.dart";
import "../../../../reuseable/utils/open_bottom_sheet.dart";
import "../../../../reuseable/utils/show_lenda_dialog.dart";
import "../../wallet_settings/views/components/wallet_settings_list_tile.dart";
import "bottom_sheets/change_transaction_pin_bottom_sheet.dart";
import "bottom_sheets/set_transaction_pin_bottom_sheet.dart";
import "dialogs/reset_transaction_pin_dialog.dart";

class TransactionPinScreen extends StatelessWidget {
  static const routeName = "/transaction_pin";
  const TransactionPinScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return InactivityWrapper(
      child: Scaffold(
        appBar: AppBar(
          leading: const AppBarBackButton(),
          centerTitle: true,
          title: const Text(
            "Transaction Pin",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          bottom: const PreferredSize(
            preferredSize: Size.fromHeight(0),
            child: Divider(
              color: Color(0xFFD9DBE9),
            ),
          ),
        ),
        body: ListView(
          padding: const EdgeInsets.only(left: 16, right: 16, top: 16),
          children: [
            WalletSettingsListTile(
              leadingIcon: AppAssets.securityTransactionPinIcon,
              title: "Set Transaction Pin",
              subtitle: "Requires your PIN before every transaction",
              onTap: () => openBottomSheet(
                height: 450,
                sheet: const SetTransactionPinBottomSheet(),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: WalletSettingsListTile(
                leadingIcon: AppAssets.securityChangePasswordIcon,
                title: "Change Transaction Pin",
                subtitle: "Requires your PIN before every transaction",
                onTap: () => openBottomSheet(
                  height: 580,
                  sheet: const ChangeTransactionPinBottomSheet(),
                ),
              ),
            ),
            WalletSettingsListTile(
              leadingIcon: AppAssets.securityActivateBiometricsIcon,
              title: "Reset Transaction Pin",
              subtitle: "Enable your fingerprint to open app",
              onTap: () => showLendaDialog(
                dialog: const ResetTransactionPinDialog(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
