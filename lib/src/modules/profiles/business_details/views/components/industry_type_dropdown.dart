import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/app_text_field_dropdown.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../providers/business_details_provider.dart";

class IndustryTypeDropdown extends ConsumerWidget {
  const IndustryTypeDropdown({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(businessDetailsProvider);

    return AppTextFieldDropdown(
      label: "Industry",
      items: const [
        "Agriculture",
        "Autos",
        "Agency Banking",
        "Beauty products",
        "Fashion",
        "Food and Beverages",
        "Furniture and Fittings",
        "Health and Pharma Products",
        "Electronics",
        "House Appliances",
        "Industrial goods",
        "Office Supplies",
        "Packaging and Plastics",
        "Personal Care",
        "Consulting Services",
        "Education",
        "Home Services",
        "Logistics",
        "Media and Entertainment",
        "Professional Services",
        "Technology Services",
        "Utility Services",
        "General merchandise",
        "Others",
      ],
      hintText: "Select your industry",
      value: provider.industryType,
      validator: Validator.instance.vaildateString,
      onChanged: provider.onIndustryTypeChanged,
    );
  }
}
