import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../providers/login_provider.dart";

class LoginPasswodTextField extends ConsumerWidget {
  const LoginPasswodTextField({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(loginProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: AppTextField(
        // label: "Password",
        hintText: "Enter your password",
        obscureText: true,
        keyboardType: TextInputType.visiblePassword,
        textInputAction: TextInputAction.next,
        validator: Validator.instance.validateLoginPassword,
        controller: provider.passwordCtrl,
      ),
    );
  }
}
