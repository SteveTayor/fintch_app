import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/pin_text_field.dart";
import "../../providers/verify_account_provider.dart";

class OtpCodeTextField extends ConsumerWidget {
  const OtpCodeTextField({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(verifyAccountProvider);

    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 24),
      child: Center(
        child: PinTextField(
          controller: provider.otpCtrl,
          length: 6,
          onChanged: provider.onChanged,
        ),
      ),
    );
  }
}
