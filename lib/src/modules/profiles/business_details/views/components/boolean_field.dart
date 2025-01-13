import "package:flutter/material.dart";

import "../../../../../configs/theme/app_colors.dart";


class BooleanField extends StatelessWidget {
  const BooleanField({
    required this.question,
    required this.value,
    required this.onChanged,
    super.key,
  });

  final String question;
  final bool? value;
  final void Function(bool?) onChanged;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.white,
      elevation: .8,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: const Color(0xFFCED4DA),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: Text(
                  question,
                  textAlign: TextAlign.center,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Radio(
                        value: true,
                        groupValue: value,
                        onChanged: onChanged,
                      ),
                      const Text("Yes"),
                    ],
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Radio(
                        value: false,
                        groupValue: value,
                        onChanged: onChanged,
                      ),
                      const Text("No"),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
