import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/app_text_field_dropdown.dart";
import "../../providers/transfer_funds_provider.dart";

class BanksDropdown extends ConsumerWidget {
  const BanksDropdown({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(transferFundsProvider);

    if (provider.transferIsIntra) return const SizedBox.shrink();

    return AppTextFieldDropdown(
      label: "Bank",
      hintText: "Select Bank",
      value: provider.bank,
      makeLabelBold: true,
      items: provider.banks,
      onChanged: provider.onBankChanged,
    );
  }
}
