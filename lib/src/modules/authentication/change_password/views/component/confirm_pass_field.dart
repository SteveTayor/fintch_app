import "package:flutter/material.dart";

import "../../../../../reuseable/utils/extensions/context_extension.dart";

class ChangePasswordText extends StatelessWidget {
  const ChangePasswordText({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 16,
      children: [
        const SizedBox(height: 24),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Text(
            "Please enter your email address to receive a password "
            "reset link",
            textAlign: TextAlign.center,
            style: context.textTheme.bodyMedium
                ?.copyWith(fontWeight: FontWeight.w400, fontSize: 14),
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 7),
          child: Divider(color: Color(0xFFD9DBE9)),
        ),
      ],
    );
  }
}
