import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../configs/theme/app_colors.dart";
import "../../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../providers/transfer_funds_provider.dart";
import "account_name_loading_indicator.dart";

class AccountNameTextField extends ConsumerWidget {
  const AccountNameTextField({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(transferFundsProvider);

    return Padding(
      padding:
          EdgeInsets.symmetric(vertical: provider.transferIsIntra ? 0 : 16),
      child: AppTextField(
        label: "Account Name",
        makeLabelBold: true,
        prefixIcon: const Padding(
          padding: EdgeInsets.only(left: 10),
          child: Icon(
            Icons.badge_rounded,
            color: AppColors.primary,
          ),
        ),
        hintText: "Auto generated Account Name",
        readOnly: true,
        suffixIcon: AccountNameLoadingIndicator(provider.loadingAccountName),
        controller: provider.accountNameCtrl,
        validator: Validator.instance.vaildateString,
      ),
    );
  }
}
