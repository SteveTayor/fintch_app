import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../../reuseable/components/text_fields/app_text_field.dart";

import "../provider/funds_trransfer_flow.dart"; // Ensure this import matches your provider file location

class AccountNumberInput extends ConsumerWidget {
  const AccountNumberInput({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(transferFlowProvider);
    final notifier = ref.read(transferFlowProvider.notifier);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: const TextSpan(
            text: "Account Number ",
            style: TextStyle(
              fontWeight: FontWeight.w400,
              color: Colors.black,
            ),
            children: <TextSpan>[
              TextSpan(
                text: "*",
                style: TextStyle(
                  color: Colors.red,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        AppTextField(
          hintText: "Enter account number",
          maxLength: 10,
          controller: provider.accountNumberCtrl,
          keyboardType: TextInputType.number,
          textInputAction: TextInputAction.next,
          onChanged: (value) {
            notifier.accountNumber = value; // Update provider directly
            if (value?.length == 10) {
              notifier.handleAccountNumberEntry(value!);
            }
          },
          validator: (value) {
            if (value == null || value.isEmpty) {
              return "Please enter account number";
            }
            if (value.length != 10) {
              return "Account number must be 10 digits";
            }
            return null;
          },
        ),
      ],
    );
  }
}
