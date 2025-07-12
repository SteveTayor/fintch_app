import "package:flutter/material.dart";

import "../../../../../configs/route_config.dart";

class SignUpTextButton extends StatelessWidget {
  const SignUpTextButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text("Do not have an account?"),
        TextButton(
          onPressed: () => navigator.pop(),
          child: const Text("Sign Up"),
        ),
      ],
    );
  }
}
