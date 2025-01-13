import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../providers/business_details_provider.dart";

class BusinessAddressTextField extends ConsumerWidget {
  const BusinessAddressTextField({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(businessDetailsProvider);

    return AppTextField(
      label: "Business Address",
      hintText: "Input your business address",
      keyboardType: TextInputType.name,
      textCapitalization: TextCapitalization.sentences,
      textInputAction: TextInputAction.next,
      validator: Validator.instance.vaildateAddress,
      controller: provider.businessAddressCtrl,
    );
  }
}
