import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../providers/personal_info_provider.dart";

class LastNameTextField extends ConsumerWidget {
  const LastNameTextField({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(personalInfoProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: AppTextField(
        label: "Last Name",
        readOnly: true,
        controller: provider.lastNameCtrl,
      ),
    );
  }
}
