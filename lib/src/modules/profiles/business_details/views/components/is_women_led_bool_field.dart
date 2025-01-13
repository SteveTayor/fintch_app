import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../providers/business_details_provider.dart";
import "boolean_field.dart";

class IsWomenLedBoolField extends ConsumerWidget {
  const IsWomenLedBoolField({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(businessDetailsProvider);

    return BooleanField(
      question: "Is this a women led business?",
      value: provider.isWomenLed,
      onChanged: provider.onisWomenLedChanged,
    );
  }
}
