import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../../reuseable/utils/validators/phone_number_formatter.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../providers/business_details_provider.dart";

class TinTextField extends ConsumerWidget {
  const TinTextField({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(businessDetailsProvider);

    // TODO(Mitchel): Make this optional
    return AppTextField(
      label: "TIN",
      hintText: "Input your TIN",
      keyboardType: TextInputType.number,
      textInputAction: TextInputAction.next,
      inputFormatters: [NumberInputFormatter()],
      validator: Validator.instance.vaildateString,
      controller: provider.tinCtrl,
    );
  }
}
