import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../providers/business_details_provider.dart";

class ShareInOrgTextField extends ConsumerWidget {
  const ShareInOrgTextField({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(businessDetailsProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: AppTextField(
        label: "Share in Organization",
        hintText: "What is your share?",
        keyboardType: TextInputType.name,
        textCapitalization: TextCapitalization.sentences,
        textInputAction: TextInputAction.next,
        validator: Validator.instance.vaildateString,
        controller: provider.shareInOrgCtrl,
      ),
    );
  }
}
