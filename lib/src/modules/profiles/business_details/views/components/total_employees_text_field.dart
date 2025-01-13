import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../../reuseable/utils/validators/phone_number_formatter.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../providers/business_details_provider.dart";

class TotalEmployeesTextField extends ConsumerWidget {
  const TotalEmployeesTextField({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(businessDetailsProvider);

    return AppTextField(
      label: "Total Number of Employees",
      hintText: "How many employees do you have?",
      keyboardType: TextInputType.number,
      textInputAction: TextInputAction.next,
      inputFormatters: [NumberInputFormatter()],
      validator: Validator.instance.vaildateString,
      controller: provider.totalEmployeesCtrl,
    );
  }
}
