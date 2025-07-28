import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../reuseable/components/app_scaffold.dart";
import "../../authentication/sign_up/views/components/login_text_button.dart";
import "components/get_started_button.dart";
import "components/onboarding_page_indicator.dart";
import "components/onboarding_page_view.dart";

class OnboardingScreen extends ConsumerWidget {
  static const routeName = "/onboarding";
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return const AppScaffold(
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          GetStartedButton(),
          LoginTextButton(),
          SizedBox(height: 20),
        ],
      ),
      body: Column(
        children: [
          OnboardingPageView(),
          OnboardingPageIndicator(),
        ],
      ),
    );
  }
}
