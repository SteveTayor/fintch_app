import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/pin_text_field.dart";
import "../../provider/investment_summary_provider.dart";

class InvestmentPinBottomSheet extends ConsumerWidget {
  const InvestmentPinBottomSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(investmentSummaryProvider);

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
            onChanged: provider.onPinEntered,
            controller: provider.pinCtrl,
            autoFocus: true,
          ),
        ),
      ],
    );
  }
}
