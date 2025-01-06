import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/app_text_field_dropdown.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../providers/personal_info_provider.dart";

class EducationalLevelDropdown extends ConsumerWidget {
  const EducationalLevelDropdown({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(personalInfoProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: AppTextFieldDropdown(
        label: "Educational Level",
        hintText: "Select your educational level",
        validator: Validator.instance.vaildateString,
        value: provider.educationalLevel,
        items: const [
          "First School Leaving Certificate",
          "O' Level",
          "Undergradute",
          "Ordinary National Diploma (OND)",
          "Higher National Diploma (HND)",
          "Bachelors",
          "Masters",
          "PhD",
        ],
        onChanged: provider.onEducationalLevelChanged,
      ),
    );
  }
}
