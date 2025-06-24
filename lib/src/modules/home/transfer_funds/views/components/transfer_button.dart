import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../providers/transfer_funds_provider.dart";

class TransferButton extends ConsumerWidget {
  const TransferButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(transferFundsProvider);

    return Padding(
      padding: const EdgeInsets.only(top: 48),
      child: AppElevatedButton(
        text: "Transfer",
        onPressed: provider.onTransfer,
      ),
    );
  }
}
