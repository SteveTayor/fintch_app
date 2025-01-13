import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/app_text_field_dropdown.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../providers/business_details_provider.dart";

class BusinessStateDropdown extends ConsumerWidget {
  const BusinessStateDropdown({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(businessDetailsProvider);
    
    return AppTextFieldDropdown(
      label: "State",
      hintText: "Select your state",
      value: provider.businessState,
      items: provider.businessStates,
      validator: Validator.instance.vaildateString,
      onChanged: provider.onBusinessStateChanged,
    );
  }
}
