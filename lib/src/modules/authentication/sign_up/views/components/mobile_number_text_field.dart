import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/phone_prefix_icon.dart";
import "../../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../../reuseable/utils/validators/phone_number_formatter.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../providers/sign_up_provider.dart";

class MobileNumberTextField extends ConsumerWidget {
  const MobileNumberTextField({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(signUpProvider);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      child: AppTextField(
        label: "Mobile Number",
        hintText: "08012345678",
        prefixIcon: const PhonePrefixIcon(),
        keyboardType: TextInputType.number,
        textInputAction: TextInputAction.next,
        inputFormatters: [NumberInputFormatter()],
        validator: Validator.instance.validateNigerianPhoneNumber,
        controller: provider.phoneCtrl,
      ),
    );
  }
}
