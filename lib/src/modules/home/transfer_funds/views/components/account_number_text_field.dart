import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../providers/transfer_funds_provider.dart";

class AccountNumberTextField extends ConsumerWidget {
  const AccountNumberTextField({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(transferFundsProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: AppTextField(
        label: "Account Number",
        makeLabelBold: true,
        hintText: "Enter beneficiary wallet number",
        maxLength: 10,
        controller: provider.accountNumberCtrl,
        keyboardType: TextInputType.number,
        textInputAction: TextInputAction.next,
        validator: Validator.instance.validateAccoountNumber,
        onChanged: provider.onAccountNumberChanged,
      ),
    );
  }
}
