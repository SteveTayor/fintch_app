import "../../../../../reuseable/components/buttons/app_elevated_button.dart";
import "package:flutter/material.dart";

class SignUpButton extends StatelessWidget {
  const SignUpButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: AppElevatedButton(
        text: "Sign Up",
        onPressed: () {},
      ),
    );
  }
}
