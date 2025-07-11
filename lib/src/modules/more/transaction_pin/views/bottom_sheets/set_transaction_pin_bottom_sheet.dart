import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../../reuseable/components/text_fields/pin_text_field.dart";
import "../../../../../reuseable/utils/show_text.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../provider/transaction_pin_provider.dart";

class SetTransactionPinBottomSheet extends ConsumerStatefulWidget {
  const SetTransactionPinBottomSheet({super.key});

  @override
  ConsumerState<SetTransactionPinBottomSheet> createState() =>
      _SetTransactionPinBottomSheetState();
}

class _SetTransactionPinBottomSheetState
    extends ConsumerState<SetTransactionPinBottomSheet> {
  bool _obscurePin = true;

  @override
  Widget build(BuildContext context) {
    final provider = ref.watch(transactionPinProvider);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: Text(
            "Please create your transaction pin for authorizing all transfers",
            textAlign: TextAlign.center,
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
            final pinError =
                Validator.instance.confirmPin(val, provider.newPinCtrl.text);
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
          padding: const EdgeInsets.only(top: 48),
          child: AppElevatedButton(
            text: provider.isLoading ? "Creating..." : "Create New Pin",
            shape: const StadiumBorder(),
            onPressed: provider.isLoading
                ? null
                : () async {
                    // Validate pins before calling provider
                    final newPin = provider.newPinCtrl.text.trim();
                    final confirmPin = provider.confirmPinCtrl.text.trim();
                    final pinError = Validator.instance.pin(newPin);
                    final confirmError =
                        Validator.instance.confirmPin(confirmPin, newPin);

                    if (pinError != null) {
                      showErrorText(pinError);
                      return;
                    }
                    if (confirmError != null) {
                      showErrorText(confirmError);
                      return;
                    }
                    if (newPin != confirmPin) {
                      showErrorText("PINs do not match");
                      return;
                    }
                    await ref
                        .read(transactionPinProvider)
                        .createTransactionPin(context);
                  },
          ),
        ),
      ],
    );
  }
}
