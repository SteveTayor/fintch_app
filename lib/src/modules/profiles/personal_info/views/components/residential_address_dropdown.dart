import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/app_text_field_dropdown.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../providers/personal_info_provider.dart";

class ResidentialAddressDropdown extends ConsumerWidget {
  const ResidentialAddressDropdown({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(personalInfoProvider);

    return AppTextFieldDropdown(
      label: "Residential Status",
      hintText: "Select your residential status",
      value: provider.residentialStatus,
      validator: Validator.instance.vaildateString,
      items: const [
        "Renting",
        "Owner",
        "Subletting",
      ],
      onChanged: provider.onResidentialStatusChanged,
    );
  }
}
