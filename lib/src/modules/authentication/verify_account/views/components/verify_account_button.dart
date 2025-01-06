import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../providers/verify_account_provider.dart";

class VerifyAccountButton extends ConsumerWidget {
  const VerifyAccountButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(verifyAccountProvider);

    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: AppElevatedButton(
        text: "Verify Account",
        onPressed: provider.onVerifyAccount,
      ),
    );
  }
}
