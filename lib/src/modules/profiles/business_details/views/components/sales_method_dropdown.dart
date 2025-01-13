import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/app_text_field_dropdown.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../providers/business_details_provider.dart";

class SalesMethodDropdown extends ConsumerWidget {
  const SalesMethodDropdown({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(businessDetailsProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: AppTextFieldDropdown(
        label: "Sales Method",
        items: const [
          "I sell online (Jumia, Konga etc)",
          "I distribute FMCG Goods",
          "I buy and sell Agro-Commodities",
          "I have a physical shop",
          "Others",
        ],
        hintText: "Select your sales method",
        value: provider.salesMethod,
        validator: Validator.instance.vaildateString,
        onChanged: provider.onSalesMethodChanged,
      ),
    );
  }
}
