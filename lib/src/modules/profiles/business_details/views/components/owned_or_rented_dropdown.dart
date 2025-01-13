import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/app_text_field_dropdown.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../providers/business_details_provider.dart";

class OwnedOrRentedDropdown extends ConsumerWidget {
  const OwnedOrRentedDropdown({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(businessDetailsProvider);
    
    return AppTextFieldDropdown(
      label: "Owned or Rented",
      items: const [
        "Owned",
        "Rented",
      ],
      hintText: "Select your business property status",
      value: provider.ownedOrRented,
      validator: Validator.instance.vaildateString,
      onChanged: provider.onOwnedOrRentedChanged,
    );
  }
}
