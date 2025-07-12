import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../configs/theme/app_colors.dart";
import "login_button.dart";
import "login_email_text_field.dart";
import "login_passwod_text_field.dart";
import "remember_me_checkbox.dart";
import "sign_up_text_button.dart";

class LoginCredentialsBox extends ConsumerWidget {
  const LoginCredentialsBox({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 90, 16, 0),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.white.withValues(alpha: .9),
          borderRadius: BorderRadius.circular(16),
          // border: Border.all(
          //   color: const Color(0xFFD9DBE9),
          // ),
        ),
        child: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LoginEmailTextField(),
            LoginPasswodTextField(),
            RememberMeCheckbox(),
            LoginButton(),
            SignUpTextButton(),
            SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
