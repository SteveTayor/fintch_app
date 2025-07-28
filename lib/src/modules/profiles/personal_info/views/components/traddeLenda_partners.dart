import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/app_text_field_dropdown.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../providers/personal_info_provider.dart";

class TradeLendaPartnersDropdown extends ConsumerWidget {
  const TradeLendaPartnersDropdown({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(personalInfoProvider);

    const partners = [
      "Wemy Industries",
      "Agroeknor",
      "OminBiz Inc",
      "Fastizers",
      "Pricepally",
      "Regxta",
      "Sabi",
      "Agriarche",
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: AppTextFieldDropdown(
        label: "Select a TradeLenda Partner",
        hintText: "Choose Partner",
        validator: Validator.instance.vaildateString,
        value: provider.tradeLendaPartner,
        items: partners,
        onChanged: provider.onTradeLendaPartnerChanged,
      ),
    );
  }
}
