import "package:flutter/material.dart";

import "../../../../configs/app_assets.dart";
import "../../../../configs/theme/app_colors.dart";
import "../../../../reuseable/components/app_svg_image.dart";
import "../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../reuseable/utils/extensions/context.dart";
import "../../sign_up/views/components/trade_lenda_logo_app_bar.dart";

class LoginScreen extends StatelessWidget {
  static const routeName = "/login";
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TradeLendaLogoAppBar(
        "logo",
        width: context.width * .045,
        height: context.height * .045,
      ),
      body: Container(
        constraints: const BoxConstraints.expand(),
        child: Stack(
          children: [
            Align(
              alignment: Alignment.topCenter,
              child: AppSvgImage(
                AppAssets.loginAesthetics,
                width: context.width,
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 90, 16, 0),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.white.withOpacity(.9),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(top: 32, bottom: 16),
                        child: AppTextField(
                          label: "Email address",
                        ),
                      ),
                      AppTextField(
                        label: "Password",
                        obscureText: true,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
