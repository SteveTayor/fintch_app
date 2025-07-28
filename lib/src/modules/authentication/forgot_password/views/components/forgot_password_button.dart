import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../provider/forgot_password_provider.dart";

class ForgotSubmitButton extends ConsumerWidget {
  const ForgotSubmitButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(forgotPasswordProvider);
    final provider = ref.read(forgotPasswordProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 24),
      child: AppElevatedButton(
        text: vm.isSubmitting ? "Sending..." : "Submit",
        onPressed: vm.isSubmitting ? null : provider.submit,
        shape: const StadiumBorder(),
      ),
    );
  }
}
