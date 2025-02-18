import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../providers/business_details_provider.dart";

class BusinessSaveAndContinueButton extends ConsumerWidget {
  const BusinessSaveAndContinueButton({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(businessDetailsProvider);
    bool shouldUpdate = provider.shouldUpdate;

    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: AppElevatedButton(
        text: shouldUpdate ? "Update" : "Save & Continue",
        onPressed: provider.onBusinessSaveAndContinue,
      ),
    );
  }
}
