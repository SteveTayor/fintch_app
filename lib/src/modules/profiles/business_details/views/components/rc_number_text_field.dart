import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../providers/business_details_provider.dart";

class RcNumberTextField extends ConsumerWidget {
  const RcNumberTextField({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(businessDetailsProvider);
    
    return AppTextField(
      label: "RC Number",
      hintText: "Enter your RC Number",
      keyboardType: TextInputType.name,
      textCapitalization: TextCapitalization.characters,
      textInputAction: TextInputAction.next,
      validator: Validator.instance.vaildateString,
      controller: provider.rcNumberCtrl,
    );
  }
}
