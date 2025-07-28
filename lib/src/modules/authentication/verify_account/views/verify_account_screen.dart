import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../reuseable/components/app_scaffold.dart";
import "../../../../reuseable/components/inactivity_wrapper.dart";
import "../../sign_up/views/components/trade_lenda_logo_app_bar.dart";
import "../providers/verify_account_provider.dart";
import "components/mail_image.dart";
import "components/resend_veirification_button.dart";
import "components/verify_your_account_box.dart";

class VerifyAccountScreen extends ConsumerWidget {
  static const routeName = "/verify_account";
  const VerifyAccountScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(verifyAccountProvider);

    return InactivityWrapper(
      child: AppScaffold(
        onPopInvokedWithResult: (_, __) => provider.clear(),
        appBar: const TradeLendaLogoAppBar(),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: ListView(
            children: const [
              MailImage(),
              VerifyYourAccountBox(),
              ResendVeirificationButton(),
              SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }
}
