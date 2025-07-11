import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../providers/personal_info_provider.dart";

class SaveAndContinueButton extends ConsumerWidget {
  const SaveAndContinueButton({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(personalInfoProvider);

    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: AppElevatedButton(
        fixedSize: Size.fromWidth(MediaQuery.of(context).size.width),
        text: provider.shouldUpdate ? "Update" : "Save & Continue",
        onPressed: provider.shouldUpdate
            ? provider.onUpdate
            : provider.onSaveAndContinue,
      ),
    );
  }
}
