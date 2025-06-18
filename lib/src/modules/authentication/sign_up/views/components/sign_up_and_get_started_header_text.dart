import "package:flutter/material.dart";

import "../../../../../reuseable/utils/extensions/context_extension.dart";

class SignUpAndGetStartedHeaderText extends StatelessWidget {
  const SignUpAndGetStartedHeaderText({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            "Sign Up",
            textAlign: TextAlign.center,
            style: context.textTheme.headlineLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const Text(
            "Create an account to get started",
            textAlign: TextAlign.center,
            style: TextStyle(color: Color(0xFF14142B)),
          ),
        ],
      ),
    );
  }
}
