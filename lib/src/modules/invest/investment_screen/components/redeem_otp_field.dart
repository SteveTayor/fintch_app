import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../reuseable/components/text_fields/app_text_field.dart";
import "../provider/redeem_investment_provider.dart";

class RedeemInvestmentOtpTextField extends ConsumerWidget {
  const RedeemInvestmentOtpTextField({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(redeemInvestmentProvider);
    final notifier = ref.read(redeemInvestmentProvider.notifier);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: AppTextField(
        label: "OTP",
        makeLabelBold: true,
        hintText: "Enter OTP",
        keyboardType: TextInputType.number,
        controller: state.otpCtrl,
        maxLength: 6,
        // errorText: state.errorMessage,
        onChanged: notifier.onOtpEntered,
      ),
    );
  }
}
