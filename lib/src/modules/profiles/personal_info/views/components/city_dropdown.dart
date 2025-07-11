import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/app_text_field_dropdown.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../providers/personal_info_provider.dart";

class CityDropdown extends ConsumerWidget {
  const CityDropdown({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(personalInfoProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: AppTextFieldDropdown(
        label: "City",
        hintText: "Select your L.G.A",
        value: provider.city,
        items:
            provider.cities.isEmpty ? ["No cities available"] : provider.cities,
        validator: Validator.instance.vaildateString,
        onChanged: provider.onCityChanged,
      ),
    );
  }
}
