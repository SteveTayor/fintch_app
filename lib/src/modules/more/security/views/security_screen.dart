import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/app_assets.dart";
import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../reuseable/components/inactivity_wrapper.dart";
import "../../../authentication/change_password/views/change_password_screen.dart";
import "../../transaction_pin/views/transaction_pin_screen.dart";
import "../../wallet_settings/views/components/wallet_settings_list_tile.dart";
import "../provider/security_provider.dart";

class SecurityScreen extends StatelessWidget {
  static const routeName = "/security";
  const SecurityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return InactivityWrapper(
      child: Scaffold(
        appBar: AppBar(
          leading: const AppBarBackButton(),
          centerTitle: true,
          title: const Text(
            "Security",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          bottom: const PreferredSize(
            preferredSize: Size.fromHeight(0),
            child: Divider(
              color: Color(0xFFD9DBE9),
            ),
          ),
        ),
        body: Consumer(
          builder: (context, ref, child) {
            final walletSettings = ref.watch(walletSettingsProvider);
            return ListView(
              padding: const EdgeInsets.only(left: 16, right: 16, top: 16),
              children: [
                WalletSettingsListTile(
                  leadingIcon: AppAssets.securityTransactionPinIcon,
                  title: "Transaction PIN",
                  subtitle: "Requires your PIN before every transaction",
                  onTap: () =>
                      navigator.pushNamed(TransactionPinScreen.routeName),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: WalletSettingsListTile(
                    leadingIcon: AppAssets.securityChangePasswordIcon,
                    title: "Change Password",
                    subtitle: null,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (ctx) => ChangePasswordScreen(),
                        ),
                      );
                    },
                  ),
                ),
                WalletSettingsListTile(
                  leadingIcon: AppAssets.securityActivateBiometricsIcon,
                  title: "Activate Biometrics",
                  subtitle: "Enable your fingerprint to open app",
                  trailing: Switch(
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    value: walletSettings.isBiometricEnabled,
                    onChanged: (value) async {
                      await walletSettings.toggleBiometric(context, value);
                    },
                  ),
                  onTap: () async {
                    await walletSettings.toggleBiometric(
                      context,
                      !walletSettings.isBiometricEnabled,
                    );
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
