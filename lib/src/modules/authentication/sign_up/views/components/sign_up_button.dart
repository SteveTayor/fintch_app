import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../providers/sign_up_provider.dart";

class SignUpButton extends ConsumerWidget {
  const SignUpButton({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(signUpProvider);
    final ctrlProv = ref.watch(signUpProvider);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: AppElevatedButton(
        text: "Sign Up",
        isEnabled: ctrlProv.isEnabled,
        onPressed: provider.onSignUp,
      ),
    );
  }
}
