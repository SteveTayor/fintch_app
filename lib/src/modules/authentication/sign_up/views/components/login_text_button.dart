import "../../../../../reuseable/components/buttons/app_text_button.dart";
import "package:flutter/material.dart";

class LoginTextButton extends StatelessWidget {
  const LoginTextButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text("Already have an account?"),
        AppTextButton(
          onPressed: () {},
          text: "Log in",
        ),
      ],
    );
  }
}
