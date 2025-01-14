import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../providers/login_provider.dart";

class LoginEmailTextField extends ConsumerWidget {
  const LoginEmailTextField({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(loginProvider);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 32, 16, 16),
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
