import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../providers/business_details_provider.dart";

class WhenDidYouMoveTextField extends ConsumerWidget {
  const WhenDidYouMoveTextField({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(businessDetailsProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: AppTextField(
        label: "When did you move to this location?",
        hintText: "When was your business established?",
        readOnly: true,
        onTap: provider.onWhenDidYouMoveTapped,
        validator: Validator.instance.vaildateString,
        controller: provider.whenDidYouMoveCtrl,
      ),
    );
  }
}
