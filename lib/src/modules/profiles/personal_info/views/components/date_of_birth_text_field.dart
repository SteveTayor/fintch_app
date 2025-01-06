import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../providers/personal_info_provider.dart";

class DateOfBirthTextField extends ConsumerWidget {
  const DateOfBirthTextField({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(personalInfoProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: AppTextField(
        label: "Date of Birth",
        readOnly: true,
        controller: provider.dateOfBirthCtrl,
      ),
    );
  }
}
