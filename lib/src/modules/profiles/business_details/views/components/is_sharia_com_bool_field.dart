import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../providers/business_details_provider.dart";
import "boolean_field.dart";

class IsShariaComBoolField extends ConsumerWidget {
  const IsShariaComBoolField({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(businessDetailsProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: BooleanField(
        question: "Is this business Sharia Compliant?",
        value: provider.isShariaCom,
        onChanged: provider.onIsShariaComChanged,
      ),
    );
  }
}
