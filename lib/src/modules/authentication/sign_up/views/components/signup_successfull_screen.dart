import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../configs/route_config.dart";
import "../../../../../configs/theme/app_colors.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "../../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../../reuseable/components/buttons/app_outlined_button.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";
import "../../../../profiles/bvn_validation/views/bvn_validation_screen.dart";
import "../../../login/views/components/login_header_text.dart";
import "../../../verify_account/providers/verify_account_provider.dart";
import "../../../verify_account/views/verify_account_screen.dart";
import "../../providers/sign_up_provider.dart";

class SignupSuccessfulScreen extends ConsumerWidget {
  static const routeName = "/signup-success";
  const SignupSuccessfulScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(signUpProvider);
    final verifyProvider = ref.read(verifyAccountProvider);

    return Scaffold(
      body: Container(
        constraints: const BoxConstraints.expand(),
        child: Stack(
          children: [
            Align(
              alignment: Alignment.topCenter,
              child: Column(
                children: [
                  const SizedBox(height: 140),
                  AppSvgImage(
                    AppAssets.fullLogo,
                    width: context.width * .045,
                    height: context.height * .045,
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 200, 24, 0),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.white.withValues(alpha: .9),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: const Color(0xFFD9DBE9),
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 30),
                    AppSvgImage(
                      AppAssets.successCheckmark,
                      width: context.width * .15,
                      height: context.height * .15,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "Signup Successful",
                      textAlign: TextAlign.center,
                      style: context.textTheme.displaySmall,
                    ),
                    const SizedBox(height: 10),
                    Padding(
                      padding:
                          const EdgeInsets.only(top: 8, left: 12, right: 12),
                      child: Text(
                        "We've sent you an email to complete your registration",
                        textAlign: TextAlign.center,
                        style: context.textTheme.bodyLarge,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Divider(
                      color: Color(0xFFD9DBE9),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          AppElevatedButton(
                            onPressed: () {
                              navigator.pushReplacementNamed(
                                VerifyAccountScreen.routeName,
                              );
                            },
                            text: "Verify and continue",
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          AppOutlinedButton(
                            onPressed: verifyProvider.onResendVerificationCode,
                            text: "Resend Verification Email",
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 50),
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
