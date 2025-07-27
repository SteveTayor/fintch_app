import "dart:async";

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../reuseable/utils/extensions/context_extension.dart";
import "../../sign_up/views/sign_up_screen.dart";
import "../providers/login_provider.dart";
import "components/login_credentials_box.dart";
import "components/login_header_text.dart";

class LoginScreen extends ConsumerWidget {
  static const routeName = "/login";
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(loginProvider);

    return WillPopScope(
      onWillPop: () async {
        unawaited(navigator.pushNamed(SignUpScreen.routeName));
        return false; // prevent default back behavior
      },
      child: Scaffold(
        appBar: AppBar(
          leading: AppBarBackButton(
            onBackPressed: () {
              navigator.pushNamed(SignUpScreen.routeName);
            },
          ),
          title: Text(
            "Log in",
            textAlign: TextAlign.center,
            style: context.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          toolbarHeight: 80,
        ),
        body: Form(
          key: provider.formKey,
          child: Container(
            constraints: const BoxConstraints.expand(),
            child: const SingleChildScrollView(
              child: Stack(
                children: [
                  LoginHeaderText(),
                  // LoginAesthetics(),
                  LoginCredentialsBox(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
