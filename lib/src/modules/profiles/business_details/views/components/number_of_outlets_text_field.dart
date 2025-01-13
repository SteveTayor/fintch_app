import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../../reuseable/utils/validators/phone_number_formatter.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../providers/business_details_provider.dart";

class NumberOfOutletsTextField extends ConsumerWidget {
  const NumberOfOutletsTextField({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(businessDetailsProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: AppTextField(
        inputFormatters: [NumberInputFormatter()],
        label: "Number of Outlets",
        hintText: "How many business outlets do you have?",
        keyboardType: TextInputType.number,
        textInputAction: TextInputAction.next,
        validator: Validator.instance.vaildateString,
        controller: provider.numberOfOutletsCtrl,
      ),
    );
  }
}
