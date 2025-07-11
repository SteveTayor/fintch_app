import "package:flutter/material.dart";

import "../../../../../reuseable/utils/extensions/context_extension.dart";

class ResetPasswordContent extends StatelessWidget {
  const ResetPasswordContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 32),
          child: Text(
            "Reset Password",
            textAlign: TextAlign.center,
            style: context.textTheme.headlineLarge
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 8),
          child: Text(
            "Setup your new password",
            textAlign: TextAlign.center,
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 7),
          child: Divider(),
        ),
      ],
    );
  }
}
