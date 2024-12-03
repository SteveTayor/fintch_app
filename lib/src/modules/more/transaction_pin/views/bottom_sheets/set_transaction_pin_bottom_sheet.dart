import "package:flutter/material.dart";

import "../../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../../reuseable/components/text_fields/pin_text_field.dart";

class SetTransactionPinBottomSheet extends StatelessWidget {
  const SetTransactionPinBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: Text(
            "Please create your transaction pin for authorizing all transfers",
            textAlign: TextAlign.center,
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 24),
          child: PinTextField(
            label: "New Pin",
          ),
        ),
        const PinTextField(
          label: "Confirm New Pin",
        ),
        Padding(
          padding: const EdgeInsets.only(top: 48),
          child: AppElevatedButton(
            text: "Create New Pin",
            shape: const StadiumBorder(),
            onPressed: () {},
          ),
        ),
      ],
    );
  }
}
