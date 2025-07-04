import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../../reuseable/components/text_fields/pin_text_field.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../../../../reuseable/utils/show_text.dart";
import "../../provider/transaction_pin_provider.dart";

class ChangeTransactionPinBottomSheet extends ConsumerStatefulWidget {
  const ChangeTransactionPinBottomSheet({super.key});

  @override
  ConsumerState<ChangeTransactionPinBottomSheet> createState() =>
      _ChangeTransactionPinBottomSheetState();
}

class _ChangeTransactionPinBottomSheetState
    extends ConsumerState<ChangeTransactionPinBottomSheet> {
  bool _obscurePin = true;

  @override
  Widget build(BuildContext context) {
    var text =
        "Please change your transaction pin for improving transaction security";
    var texts = text.split(" ");
    final provider = ref.watch(transactionPinProvider);

    return Column(
      mainAxisSize: MainAxisSize.min,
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
        Padding(
          padding: const EdgeInsets.only(top: 24),
          child: PinTextField(
            label: "Old Pin",
            controller: provider.oldPinCtrl,
            validator: Validator.instance.pin,
            obscureText: _obscurePin,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 24),
          child: PinTextField(
            label: "New Pin",
            controller: provider.newPinCtrl,
            validator: Validator.instance.pin,
            obscureText: _obscurePin,
          ),
        ),
        PinTextField(
          label: "Confirm New Pin",
          controller: provider.confirmPinCtrl,
          validator: (val) {
            final pinError = Validator.instance
                .confirmPin(val, provider.newPinCtrl.text.trim());
            if (pinError != null) return pinError;
            if (val != provider.newPinCtrl.text) return "PINs do not match";
            return null;
          },
          obscureText: _obscurePin,
        ),
        Padding(
          padding: const EdgeInsets.only(top: 16, bottom: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Checkbox(
                value: !_obscurePin,
                onChanged: (val) {
                  setState(() {
                    _obscurePin = !val!;
                  });
                },
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    _obscurePin = !_obscurePin;
                  });
                },
                child: Text(
                  !_obscurePin ? "Hide PIN" : "Show all PIN",
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF054B99),
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 32),
          child: AppElevatedButton(
            text: provider.isLoading ? "Changing..." : "Change Pin",
            shape: const StadiumBorder(),
            onPressed: provider.isLoading
                ? null
                : () async {
                    final oldPin = provider.oldPinCtrl.text.trim();
                    final newPin = provider.newPinCtrl.text.trim();
                    final confirmPin = provider.confirmPinCtrl.text.trim();

                    final oldPinError = Validator.instance.pin(oldPin);
                    final newPinError = Validator.instance.pin(newPin);
                    final confirmPinError =
                        Validator.instance.confirmPin(confirmPin, newPin);

                    if (oldPinError != null) {
                      showErrorText(oldPinError);
                      return;
                    }
                    if (newPinError != null) {
                      showErrorText(newPinError);
                      return;
                    }
                    if (confirmPinError != null) {
                      showErrorText(confirmPinError);
                      return;
                    }
                    if (newPin != confirmPin) {
                      showErrorText("PINs do not match");
                      return;
                    }
                    await ref
                        .read(transactionPinProvider)
                        .changeTransactionPin(context);
                  },
          ),
        ),
      ],
    );
  }
}
