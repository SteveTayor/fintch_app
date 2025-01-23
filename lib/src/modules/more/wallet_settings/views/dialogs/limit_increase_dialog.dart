import "package:flutter/material.dart";

import "../../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../../reuseable/components/buttons/app_text_button.dart";
import "../../../../../reuseable/components/text_fields/app_text_field_dropdown.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";

class LimitIncreaseDialog extends StatelessWidget {
  const LimitIncreaseDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 18, right: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Request Limit Increase",
                style: context.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(onPressed: () {}, icon: const Icon(Icons.close)),
            ],
          ),
        ),
        const Divider(),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 32),
                child: AppTextFieldDropdown(
                  label: "Single Transaction Limit",
                  value: "Select Limit",
                  items: const ["Select Limit", "2", "3"],
                  onChanged: (v) {},
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 16, bottom: 32),
                child: AppTextFieldDropdown(
                  value: "Select Limit",
                  label: "Daily Transaction Limit",
                  items: const ["Select Limit", "2", "3"],
                  onChanged: (v) {},
                ),
              ),
            ],
          ),
        ),
        const Divider(),
        Padding(
          padding: const EdgeInsets.only(right: 18, bottom: 16, top: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              AppTextButton(onPressed: () {}, text: "Cancel"),
              const SizedBox(width: 10),
              AppElevatedButton(
                text: "Send Request",
                shape: const StadiumBorder(),
                onPressed: () {},
              ),
            ],
          ),
        ),
      ],
    );
  }
}
