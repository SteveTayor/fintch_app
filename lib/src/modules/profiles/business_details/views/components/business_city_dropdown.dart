import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/app_text_field_dropdown.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../providers/business_details_provider.dart";

class BusinessCityDropdown extends ConsumerWidget {
  const BusinessCityDropdown({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(businessDetailsProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: AppTextFieldDropdown(
        label: "City",
        hintText: "Select your L.G.A",
        value: provider.businessCity,
        items: provider.businessCities,
        validator: Validator.instance.vaildateString,
        onChanged: provider.onBusinessCityChanged,
      ),
    );
  }
}
