import "package:flutter/material.dart";

import "../../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../../reuseable/components/text_fields/pin_text_field.dart";

class ChangeTransactionPinBottomSheet extends StatelessWidget {
  const ChangeTransactionPinBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    var text =
        "Please change your transaction pin for improving transaction security";
    var texts = text.split(" ");
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: Text.rich(
            TextSpan(
              children: [
                for (final t in texts)
                  TextSpan(
                    text: "$t ",
                    style: t == "change"
                        ? const TextStyle(
                            color: Color(0xFF06A77D),
                            fontWeight: FontWeight.bold,
                          )
                        : null,
                  ),
              ],
            ),
            textAlign: TextAlign.center,
          ),
        ),
        const Padding(
          padding: EdgeInsets.only(top: 24),
          child: PinTextField(
            label: "Old Pin",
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
