import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../provider/redeem_investment_provider.dart";

class RedeemInvestmentButtons extends ConsumerWidget {
  const RedeemInvestmentButtons({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prov =
        ref.watch(redeemInvestmentProvider); // Watch the provider for changes
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        AppElevatedButton(
          isEnabled: true, // Always enabled for Get OTP
          text: "Get OTP",
          onPressed: () async {
            await prov.getOtp(); // Call getOtp from provider
          },
        ),
        SizedBox(width: 16),
        AppElevatedButton(
          text: "Redeem Now",
          isEnabled:
              prov.otpCtrl.text.isNotEmpty, // Enabled only if otpCtrl has data
          onPressed: () {
            prov.redeem(context); // Call redeem from provider
          },
        ),
      ],
    );
  }
}
