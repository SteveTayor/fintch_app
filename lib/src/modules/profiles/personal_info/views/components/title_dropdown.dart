import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/app_text_field_dropdown.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../providers/personal_info_provider.dart";

class TitleDropdown extends ConsumerWidget {
  const TitleDropdown({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(personalInfoProvider);

    return AppTextFieldDropdown(
      label: "Title",
      hintText: "Select a title",
      value: provider.title,
      items: const ["Mr", "Mrs", "Miss"],
      validator: Validator.instance.vaildateString,
      onChanged: provider.onTitleChanged,
    );
  }
}
