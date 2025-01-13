import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/app_text_field_dropdown.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../providers/business_details_provider.dart";

class BusinessDurationDropdown extends ConsumerWidget {
  const BusinessDurationDropdown({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(businessDetailsProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: AppTextFieldDropdown(
        label: "Busness Duration",
        items: const [
          "0-1 years",
          "1-3 years",
          "3-5 years",
          "5-10 years",
          "10+ years",
        ],
        hintText: "How long have you been in business?",
        value: provider.businessDuration,
        validator: Validator.instance.vaildateString,
        onChanged: provider.onBusinessDurationChanged,
      ),
    );
  }
}
