import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../providers/business_details_provider.dart";
import "boolean_field.dart";

class IsRegisteredBoolField extends ConsumerWidget {
  const IsRegisteredBoolField({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(businessDetailsProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: BooleanField(
        question: "Has this business been registered?",
        value: provider.isRegistered,
        onChanged: provider.onIsRegisteredChanged,
      ),
    );
  }
}
