import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../providers/sign_up_provider.dart";

class FirstNameTextField extends ConsumerWidget {
  const FirstNameTextField({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(signUpProvider);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: AppTextField(
        label: "First Name",
        hintText: "John",
        keyboardType: TextInputType.name,
        textCapitalization: TextCapitalization.words,
        textInputAction: TextInputAction.next,
        validator: Validator.instance.vaildateName,
        controller: provider.firstNameCtrl,
      ),
    );
  }
}
