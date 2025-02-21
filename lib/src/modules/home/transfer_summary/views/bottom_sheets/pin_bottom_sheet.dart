import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/pin_text_field.dart";
import "../../providers/transfer_summary_provider.dart";

class PinBottomSheet extends ConsumerWidget {
  const PinBottomSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(transferSummaryProvider);

    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: Text(
            "Input your pin to complete this transfer",
            textAlign: TextAlign.center,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 24),
          child: PinTextField(
            label: "Input your Pin",
            onChanged: provider.onChanged,
            controller: provider.pinCtrl,
            autoFocus: true,
          ),
        ),
      ],
    );
  }
}
