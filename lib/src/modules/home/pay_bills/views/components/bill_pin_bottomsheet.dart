import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/inactivity_wrapper.dart";
import "../../../../../reuseable/components/text_fields/pin_text_field.dart";
import "../../provider/bill_summary_provider.dart";

class BillPinBottomSheet extends ConsumerWidget {
  final String providerId;

  const BillPinBottomSheet({required this.providerId, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(billingSummaryProvider(providerId).notifier);

    return InactivityWrapper(
      child: Column(
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Text(
              "Input your pin to complete this purchase",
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
      ),
    );
  }
}
