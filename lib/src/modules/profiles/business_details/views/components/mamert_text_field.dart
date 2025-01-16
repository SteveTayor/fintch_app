import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../providers/business_details_provider.dart";

class MamertTextField extends ConsumerWidget {
  const MamertTextField({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(businessDetailsProvider);

    // TODO(Mitchel): Make this optional
    return AppTextField(
      label: "MAMERT",
      hintText: "Input your MAMERT",
      keyboardType: TextInputType.name,
      textCapitalization: TextCapitalization.sentences,
      textInputAction: TextInputAction.next,
      validator: Validator.instance.vaildateString,
      controller: provider.mamertCtrl,
    );
  }
}
