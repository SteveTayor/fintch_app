import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../providers/personal_info_provider.dart";

class AddressTextField extends ConsumerWidget {
  const AddressTextField({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(personalInfoProvider);

    return AppTextField(
      label: "Address",
      hintText: "Input your address",
      keyboardType: TextInputType.streetAddress,
      textCapitalization: TextCapitalization.sentences,
      textInputAction: TextInputAction.next,
      validator: Validator.instance.vaildateAddress,
      controller: provider.addressCtrl,
    );
  }
}
