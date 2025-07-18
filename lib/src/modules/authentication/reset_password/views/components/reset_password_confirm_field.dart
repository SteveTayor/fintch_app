import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../provider/reset_password_provider.dart";

class ResetConfirmNewPasswordField extends ConsumerWidget {
  const ResetConfirmNewPasswordField({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(resetPasswordProvider);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: AppTextField(
        label: "Confirm Password",
        controller: provider.confirmPasswordCtrl,
        hintText: "**********",
        obscureText: true,
        keyboardType: TextInputType.visiblePassword,
        textInputAction: TextInputAction.next,
        validator: (value) => Validator.instance.validateConfirmPassword(
          value,
          provider.passwordCtrl.text,
        ),
      ),
    );
  }
}
