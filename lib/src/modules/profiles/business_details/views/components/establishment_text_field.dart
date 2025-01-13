import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../providers/business_details_provider.dart";

class EstablishmentTextField extends ConsumerWidget {
  const EstablishmentTextField({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(businessDetailsProvider);
    
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: AppTextField(
        label: "Establishment Date",
        hintText: "When was your business established?",
        readOnly: true,
        onTap: provider.onEstablishmentDateTapped,
        validator: Validator.instance.vaildateString,
        controller: provider.establishmentCtrl,
      ),
    );
  }
}
