import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../providers/login_provider.dart";

class LoginButton extends ConsumerWidget {
  const LoginButton({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(loginProvider);
    final ctrlProv = ref.watch(loginProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      child: AppElevatedButton(
        text: "Log In",
        isEnabled: ctrlProv.isEnabled,
        onPressed: provider.onLogin,
        shape: const StadiumBorder(),
      ),
    );
  }
}
