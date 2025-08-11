import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../provider/change_password_provider.dart";

class ChangePasswordButton extends ConsumerWidget {
  const ChangePasswordButton({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // final provider = ref.read(changePasswordProvider);
    final ctrlProv = ref.watch(changePasswordProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      child: AppElevatedButton(
        text: "Save Changes",
        isEnabled: ctrlProv.isEnabled,
        onPressed: ctrlProv.isEnabled
            ? () async =>
                ref.read(changePasswordProvider).onChangePassword(context)
            : null,
        shape: const StadiumBorder(),
      ),
    );
  }
}
