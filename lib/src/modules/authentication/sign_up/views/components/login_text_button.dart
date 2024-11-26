import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/buttons/app_text_button.dart";
import "../../providers/sign_up_provider.dart";

class LoginTextButton extends ConsumerWidget {
  const LoginTextButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(signUpProvider);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text("Already have an account?"),
        AppTextButton(
          onPressed: provider.onLogin,
          text: "Log in",
        ),
      ],
    );
  }
}
