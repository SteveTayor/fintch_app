import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/app_text_field_dropdown.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../providers/personal_info_provider.dart";

class StateDropdown extends ConsumerWidget {
  const StateDropdown({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(personalInfoProvider);

    return AppTextFieldDropdown(
      label: "State",
      hintText: "Select your state",
      value: provider.state,
      items: provider.states,
      validator: Validator.instance.vaildateString,
      onChanged: provider.onStateChanged,
    );
  }
}
