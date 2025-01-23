import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../providers/login_provider.dart";

class RememberMeCheckbox extends ConsumerWidget {
  const RememberMeCheckbox({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(loginProvider);

    return Padding(
      padding: const EdgeInsets.only(left: 4, right: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Checkbox(
                value: provider.rememberMe,
                onChanged: provider.onRememberMeChanged,
              ),
              const Text("Remember me"),
            ],
          ),
          TextButton(
            onPressed: provider.onForgotPassword,
            child: const Text("Forgot Pssword"),
          ),
        ],
      ),
    );
  }
}
