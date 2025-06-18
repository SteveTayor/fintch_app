import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../sign_up/views/components/trade_lenda_logo_app_bar.dart";
import "../providers/login_provider.dart";
import "components/login_aesthetics.dart";
import "components/login_credentials_box.dart";
import "components/login_header_text.dart";

class LoginScreen extends ConsumerWidget {
  static const routeName = "/login";
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(loginProvider);

    return Scaffold(
      appBar: const TradeLendaLogoAppBar(
        // width: context.width * .045,
        // height: context.height * .045,
        leading: AppBarBackButton(),
      ),
      body: Form(
        key: provider.formKey,
        child: Container(
          constraints: const BoxConstraints.expand(),
          child: const SingleChildScrollView(
            child: Stack(
              children: [
                LoginHeaderText(),
                LoginAesthetics(),
                LoginCredentialsBox(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
