import "package:flutter/material.dart";

import "../../../../reuseable/components/app_scaffold.dart";
import "../../sign_up/views/components/trade_lenda_logo_app_bar.dart";
import "components/mail_image.dart";
import "components/resend_veirification_button.dart";
import "components/verify_your_account_box.dart";

class VerifyAccountScreen extends StatelessWidget {
  static const routeName = "/verify_account";
  const VerifyAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: const TradeLendaLogoAppBar("logo"),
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
    );
  }
}
