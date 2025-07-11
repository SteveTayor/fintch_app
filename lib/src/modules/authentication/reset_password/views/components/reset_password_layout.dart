import "package:flutter/material.dart";

import "reset_password_button.dart";
import "reset_password_confirm_field.dart";
import "reset_password_content.dart";
import "reset_password_field.dart";
import "reset_password_header.dart";

class ResetPasswordLayout extends StatelessWidget {
  const ResetPasswordLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        ResetPasswordHeader(),
        ResetPasswordContent(),
        ResetNewPasswordField(),
        ResetConfirmNewPasswordField(),
        ResetSubmitButton(),
      ],
    );
  }
}
