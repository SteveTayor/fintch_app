import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../configs/route_config.dart";
import "../../providers/login_provider.dart";

class SignUpTextButton extends ConsumerWidget {
  const SignUpTextButton({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(loginProvider);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text("Do not have an account?"),
        TextButton(
          onPressed: () => provider.onSignUp(),
          child: const Text("Sign Up"),
        ),
      ],
    );
  }
}
