import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/app_text_field_dropdown.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../providers/business_details_provider.dart";

class BusinessTypeDropdown extends ConsumerWidget {
  const BusinessTypeDropdown({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(businessDetailsProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: AppTextFieldDropdown(
        label: "Business Type",
        hintText: "Select your L.G.A",
        value: provider.businessType,
        items: const [
          "Sole Proprietorship",
          "Private Limited Company",
          "Public Limited Company",
          "Public Company Limited by Guarantee",
          "Private Unlimited Company",
          "Others",
        ],
        validator: Validator.instance.vaildateString,
        onChanged: provider.onBusinessTypeChanged,
      ),
    );
  }
}
