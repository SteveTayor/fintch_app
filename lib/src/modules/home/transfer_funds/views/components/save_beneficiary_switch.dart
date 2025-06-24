import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/utils/extensions/context_extension.dart";
import "../../providers/transfer_funds_provider.dart";

class SaveBeneficiarySwitch extends ConsumerWidget {
  const SaveBeneficiarySwitch({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(transferFundsProvider);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Save Beneficiary",
          style: context.textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: const Color(0xFF054B99),
          ),
        ),
        Switch(
          value: provider.saveBeneficiary,
          onChanged: provider.onSaveBeneficiary,
        ),
      ],
    );
  }
}
