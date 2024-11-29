import "package:flutter/material.dart";

import "../../../../configs/app_assets.dart";
import "../../../../configs/route_config.dart";
import "../../../../configs/theme/app_colors.dart";
import "../../../../reuseable/components/app_svg_image.dart";
import "../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../reuseable/utils/extensions/context.dart";
import "../../forgot_password/views/forgot_password_screen.dart";
import "../../sign_up/views/components/trade_lenda_logo_app_bar.dart";

class LoginScreen extends StatelessWidget {
  static const routeName = "/login";
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TradeLendaLogoAppBar(
        // width: context.width * .045,
        // height: context.height * .045,
        leading: const AppBarBackButton(),
      ),
      body: Container(
        constraints: const BoxConstraints.expand(),
        child: Stack(
          children: [
            Align(
              alignment: Alignment.topCenter,
              child: Text(
                "Login",
                style: context.textTheme.displayMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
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
                  border: Border.all(
                    color: const Color(0xFFD9DBE9),
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Padding(
                      padding: EdgeInsets.fromLTRB(16, 32, 16, 16),
                      child: AppTextField(
                        label: "Email address",
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: AppTextField(
                        label: "Password",
                        obscureText: true,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 4, right: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Checkbox(value: false, onChanged: (v) {}),
                              const Text("Remember me"),
                            ],
                          ),
                          TextButton(
                            onPressed: () => navigator
                                .pushNamed(ForgotPasswordScreen.routeName),
                            child: const Text("Forgot Pssword"),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: AppElevatedButton(
                        text: "Log In",
                        onPressed: () {},
                        shape: const StadiumBorder(),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("Don't have an account?"),
                        TextButton(
                          onPressed: () => navigator.pop(),
                          child: const Text("Sign Up"),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
