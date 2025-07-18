import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../reuseable/utils/extensions/context_extension.dart";
import "../providers/sign_up_provider.dart";
import "components/email_address_text_field.dart";
import "components/first_name_text_field.dart";
import "components/last_name_text_field.dart";
import "components/login_text_button.dart";
import "components/mobile_number_text_field.dart";
import "components/password_text_field.dart";
import "components/referral_code_text_field.dart";
import "components/sign_up_and_get_started_header_text.dart";
import "components/sign_up_button.dart";
import "components/terms_and_conditions_check_box.dart";
import "components/trade_lenda_logo_app_bar.dart";

class SignUpScreen extends ConsumerWidget {
  static const routeName = "/sign_up";
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(signUpProvider);

    return Scaffold(
      appBar: AppBar(
        leading: const AppBarBackButton(),
        title: Text(
          "Sign Up",
          textAlign: TextAlign.center,
          style: context.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        toolbarHeight: 80,
      ),
      body: Form(
        key: provider.formKey,
        child: ListView(
          children: const [
            SignUpAndGetStartedHeaderText(),
            FirstNameTextField(),
            LastNameTextField(),
            EmailAddressTextField(),
            MobileNumberTextField(),
            PasswordTextField(),
            ReferralCodeTextField(),
            TermsAndConditionsCheckBox(),
            SignUpButton(),
            LoginTextButton(),
            SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
}
