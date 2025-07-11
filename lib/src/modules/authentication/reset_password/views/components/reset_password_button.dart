import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../provider/reset_password_provider.dart";

class ResetSubmitButton extends ConsumerWidget {
  const ResetSubmitButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(resetPasswordProvider);
    final provider = ref.read(resetPasswordProvider);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: AppElevatedButton(
        text: vm.isSubmitting ? 'Saving...' : 'Save Changes',
        onPressed: vm.isSubmitting ? null : provider.submit,
        shape: const StadiumBorder(),
      ),
    );
  }
}
