import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../providers/identity_verified_provider/identity_verified_provider.dart";

class IdentityVerifiedButton extends ConsumerWidget {
  const IdentityVerifiedButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(identityVerifiedProvider);

    return Padding(
      padding: const EdgeInsets.all(16),
      child: AppElevatedButton(
        text: "Continue",
        onPressed: provider.onContinue,
      ),
    );
  }
}
