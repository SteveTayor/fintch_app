import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../providers/transfer_funds_provider.dart";

class NarrationTextField extends ConsumerWidget {
  const NarrationTextField({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(transferFundsProvider);

    return AppTextField(
      label: "Add Narration",
      makeLabelBold: true,
      hintText: "Enter transaction narration",
      keyboardType: TextInputType.text,
      textInputAction: TextInputAction.done,
      validator: Validator.instance.vaildateString,
      controller: provider.narrationCtrl,
    );
  }
}
