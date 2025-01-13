import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/app_text_field_dropdown.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../providers/personal_info_provider.dart";

class MaritalStatusDropdown extends ConsumerWidget {
  const MaritalStatusDropdown({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(personalInfoProvider);

    return AppTextFieldDropdown(
      label: "Marital Status",
      hintText: "Select your marital status",
      value: provider.maritalStatus,
      validator: Validator.instance.vaildateString,
      items: const [
        "Single",
        "Married",
        "Divorced",
        "Widowed",
      ],
      onChanged: provider.onMaritalStatusChanged,
    );
  }
}
