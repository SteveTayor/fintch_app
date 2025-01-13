import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../providers/business_details_provider.dart";

class PositionInOrgTextField extends ConsumerWidget {
  const PositionInOrgTextField({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(businessDetailsProvider);
    
    return AppTextField(
      label: "Position in Organization",
      hintText: "What position do you hold?",
      keyboardType: TextInputType.name,
      textCapitalization: TextCapitalization.sentences,
      textInputAction: TextInputAction.next,
      validator: Validator.instance.vaildateString,
      controller: provider.positionInOrgCtrl,
    );
  }
}
