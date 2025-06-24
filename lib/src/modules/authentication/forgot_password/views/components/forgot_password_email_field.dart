import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../provider/forgot_password_provider.dart";

class ForgotEmailTextField extends ConsumerWidget {
  const ForgotEmailTextField({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(forgotPasswordProvider);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
      child: AppTextField(
        label: "Email address",
        hintText: "example@email.com",
        keyboardType: TextInputType.emailAddress,
        textInputAction: TextInputAction.next,
        validator: Validator.instance.validateEmail,
        controller: provider.emailCtrl,
      ),
    );
  }
}
