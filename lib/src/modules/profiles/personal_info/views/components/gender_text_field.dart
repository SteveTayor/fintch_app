import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../providers/personal_info_provider.dart";

class GenderTextField extends ConsumerWidget {
  const GenderTextField({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(personalInfoProvider);

    return AppTextField(
      label: "Gender",
      hintText: "Select your gender",
      readOnly: true,
      validator: Validator.instance.vaildateString,
      controller: provider.genderCtrl,
    );
  }
}
