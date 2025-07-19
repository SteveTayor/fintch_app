import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../configs/route_config.dart";
import "../../../../../configs/theme/app_colors.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "../../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";
import "../../../../authentication/sign_up/providers/sign_up_provider.dart";
import "../../../../dashboard/views/dashboard_screen.dart";
import "../../../../profiles/account_type/providers/account_type_provider.dart";

class OnboardFlowSuccessfulScreen extends ConsumerWidget {
  static const routeName = "/onboard-success-flow";
  const OnboardFlowSuccessfulScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(signUpProvider);
    var accountType = ref.read(accountTypeProvider).accountType;

    return Scaffold(
      body: Container(
        constraints: const BoxConstraints.expand(),
        child: Stack(
          children: [
            // Align(
            //   alignment: Alignment.topCenter,
            //   child: Column(
            //     children: [
            //       const SizedBox(height: 140),
            //       AppSvgImage(
            //         AppAssets.fullLogo,
            //         width: context.width * .045,
            //         height: context.height * .045,
            //       ),
            //     ],
            //   ),
            // ),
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
                    if (accountType != "Business") ...[
                      Text(
                        "Hurray!! Your personal account is ready",
                        textAlign: TextAlign.center,
                        style: context.textTheme.headlineLarge,
                      ),
                    ] else ...[
                      Text(
                        "Hurray!! Your business account is ready",
                        textAlign: TextAlign.center,
                        style: context.textTheme.headlineLarge,
                      ),
                    ],
                    const SizedBox(height: 10),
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
                              navigator.pushNamedAndRemoveUntil(
                                DashboardScreen.routeName,
                                (route) => false,
                              );
                            },
                            text: "Proceed to Dashboard",
                          ),
                          const SizedBox(
                            height: 20,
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
