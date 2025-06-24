import "package:flutter/material.dart";

import "forgot_password_button.dart";
import "forgot_password_content.dart";
import "forgot_password_email_field.dart";
import "forgot_password_header.dart";

class ForgotPasswordLayout extends StatelessWidget {
  const ForgotPasswordLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        const SizedBox(height: 24),
        ForgotPasswordHeader(),
        ForgotPasswordText(),
        ForgotEmailTextField(),
        ForgotSubmitButton(),
      ],
    );
  }
}
