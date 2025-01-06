import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/app_text_field_dropdown.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../providers/personal_info_provider.dart";

class WhenDidYouMoveDropdown extends ConsumerWidget {
  const WhenDidYouMoveDropdown({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(personalInfoProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: AppTextFieldDropdown(
        label: "When did you move to that address?",
        hintText: "Select the range",
        validator: Validator.instance.vaildateString,
        value: provider.whenDidYouMove,
        items: const [
          "0-1 years",
          "1-3 years",
          "3-5 years",
          "5-10 years",
          "10+ years",
        ],
        onChanged: provider.onWhenDidYouMoveChanged,
      ),
    );
  }
}
