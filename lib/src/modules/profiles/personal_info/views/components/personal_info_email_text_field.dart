import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../providers/personal_info_provider.dart";

class PersonalInfoEmailTextField extends ConsumerWidget {
  const PersonalInfoEmailTextField({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(personalInfoProvider);

    return AppTextField(
      label: "Email",
      readOnly: true,
      controller: provider.emailCtrl,
    );
  }
}
