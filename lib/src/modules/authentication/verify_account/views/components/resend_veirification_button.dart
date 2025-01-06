import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/buttons/resend_otp_text_button.dart";
import "../../providers/verify_account_provider.dart";

class ResendVeirificationButton extends ConsumerWidget {
  const ResendVeirificationButton({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(verifyAccountProvider);

    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Center(
        child: ResendOtpTextButton(
          text: "Resend verification code",
          onResend: provider.onResendVerificationCode,
        ),
      ),
    );
  }
}
