import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../reuseable/components/buttons/app_outlined_button.dart";
import "../../../../reuseable/components/inactivity_wrapper.dart";
import "../../../../reuseable/components/profile_setup_app_bar.dart";
import "../../../../reuseable/components/text_fields/pin_text_field.dart";
import "../../../../reuseable/utils/show_lenda_dialog.dart";
import "../../transaction_pin/views/dialogs/reset_transaction_pin_dialog.dart";
import "../providers/set_transaction_pin_provider.dart";

class SetTransactionPinScreen extends ConsumerWidget {
  static const routeName = "/set_transaction_pin";

  final bool isConfirmation;

  const SetTransactionPinScreen({super.key, this.isConfirmation = false});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(setTransactionProvider);

    return InactivityWrapper(
      child: Scaffold(
        appBar: ProfileSetupAppBar(
          // leading: const SizedBox(width: 1),
          index: 4,
          text: isConfirmation
              ? "Confirm Transaction PIN"
              : "Set Transaction PIN",
          description: isConfirmation
              ? "Please enter your existing transaction PIN to enable biometric authentication."
              : "Please create your transaction PIN for authorizing all transfers.",
        ),
        body: ListView(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 24),
              child: Center(
                child: PinTextField(
                  label: isConfirmation ? "Enter PIN" : "New PIN",
                  controller: provider.newPinCtrl,
                ),
              ),
            ),
            Center(
              child: PinTextField(
                label: isConfirmation ? "Confirm PIN" : "Confirm New PIN",
                controller: provider.confirmNewPinCtrl,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 48, left: 24, right: 24),
              child: AppElevatedButton(
                text: isConfirmation ? "Verify PIN" : "Create New PIN",
                shape: const StadiumBorder(),
                onPressed: () =>
                    provider.onCreateNewPin(isConfirmation: isConfirmation),
              ),
            ),
            if (isConfirmation) ...[
              Padding(
                padding: const EdgeInsets.only(top: 48, left: 24, right: 24),
                child: AppOutlinedButton(
                  text: "Forgot PIN?",
                  shape: const StadiumBorder(),
                  onPressed: () => showLendaDialog(
                    dialog: const ResetTransactionPinDialog(),
                  ),
                ),
              ),
            ]
          ],
        ),
      ),
    );
  }
}
