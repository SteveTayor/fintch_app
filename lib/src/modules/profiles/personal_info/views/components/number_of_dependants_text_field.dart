import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../../reuseable/utils/validators/phone_number_formatter.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../providers/personal_info_provider.dart";

class NumberOfDependantsTextField extends ConsumerWidget {
  const NumberOfDependantsTextField({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(personalInfoProvider);

    return AppTextField(
      label: "Number of dependants",
      hintText: "How many people depend on you?",
      keyboardType: TextInputType.number,
      textInputAction: TextInputAction.next,
      inputFormatters: [NumberInputFormatter()],
      validator: Validator.instance.validateNumber,
      controller: provider.numberofDependantsCtrl,
    );
  }
}
