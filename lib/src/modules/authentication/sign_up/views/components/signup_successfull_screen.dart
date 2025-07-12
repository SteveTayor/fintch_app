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

class SignupSuccessfulScreen extends ConsumerWidget {
  static const routeName = "/signup-success";
  const SignupSuccessfulScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Container(
        constraints: const BoxConstraints.expand(),
        child: SingleChildScrollView(
          child: Stack(
            children: [
              LoginHeaderText(),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 90, 16, 0),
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
                      SizedBox(height: 30),
                      AppSvgImage(
                        AppAssets.successCheckmark,
                        width: context.width * .045,
                        height: context.height * .045,
                      ),
                      SizedBox(height: 10),
                      Text(
                        "Signup Successful",
                        textAlign: TextAlign.center,
                        style: context.textTheme.bodyLarge,
                      ),
                      SizedBox(height: 10),
                      Text(
                        "We've sent you an email to complete your registration",
                        textAlign: TextAlign.center,
                        style: context.textTheme.bodyLarge,
                      ),
                      SizedBox(height: 10),
                      Divider(
                        color: Color(0xFFD9DBE9),
                      ),
                      AppElevatedButton(
                          onPressed: () {
                            navigator.pushReplacementNamed(
                                BvnValidationScreen.routeName);
                          },
                          text: 'Verify and continue'),
                      SizedBox(
                        height: 20,
                      ),
                      AppOutlinedButton(
                          onPressed: () {}, text: 'Resend Verification Email'),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
