import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../reuseable/components/profile_setup_app_bar.dart";
import "../../../../reuseable/components/text_fields/pin_text_field.dart";
import "../providers/set_transaction_pin_provider.dart";

class SetTransactionPinScreen extends ConsumerWidget {
  static const routeName = "/set_transaction_pin";
  const SetTransactionPinScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(setTransactionProvider);

    return Scaffold(
      appBar: const ProfileSetupAppBar(
        leading: SizedBox.shrink(),
        index: 4,
        text: "Set Transaction Pin",
        description:
            "Please create your transaction pin for authorizing all transfers",
      ),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Center(
              child: PinTextField(
                label: "New Pin",
                controller: provider.newPinCtrl,
              ),
            ),
          ),
          Center(
            child: PinTextField(
              label: "Confirm New Pin",
              controller: provider.confirmNewPinCtrl,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 48, left: 24, right: 24),
            child: AppElevatedButton(
              text: "Create New Pin",
              shape: const StadiumBorder(),
              onPressed: provider.onCreateNewPin,
            ),
          ),
        ],
      ),
    );
  }
}
