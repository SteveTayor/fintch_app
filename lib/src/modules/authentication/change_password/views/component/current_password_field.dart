import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../provider/change_password_provider.dart";

class CurrentPasswordField extends ConsumerWidget {
  const CurrentPasswordField({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(changePasswordProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: AppTextField(
        label: "Current Password*",
        hintText: "Enter your password",
        obscureText: true,
        keyboardType: TextInputType.visiblePassword,
        textInputAction: TextInputAction.next,
        validator: Validator.instance.validateLoginPassword,
        controller: provider.currentPasswordCtrl,
      ),
    );
  }
}
