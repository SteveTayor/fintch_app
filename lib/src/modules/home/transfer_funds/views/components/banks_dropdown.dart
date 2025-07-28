import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../configs/theme/app_colors.dart";
import "../../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../providers/transfer_funds_provider.dart";

class BanksDropdown extends ConsumerWidget {
  const BanksDropdown({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(transferFundsProvider);

    if (provider.transferIsIntra) return const SizedBox.shrink();

    return AppTextField(
      label: "Bank Name",
      hintText: "Select Bank",
      controller: provider.bankCtrl,
      prefixIcon: const Padding(
        padding: EdgeInsets.only(left: 1),
        child: Icon(
          Icons.account_balance,
          color: AppColors.primary,
        ),
      ),
      suffixIcon: const Padding(
        padding: EdgeInsets.only(right: 8),
        child: Icon(
          Icons.arrow_drop_down,
          color: Colors.grey,
        ),
      ),
      makeLabelBold: true,
      readOnly: true,
      onTap: provider.onBankTapped,
      onChanged: provider.onBankChanged,
    );
  }
}
