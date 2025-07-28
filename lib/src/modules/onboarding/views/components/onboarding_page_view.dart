import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../providers/onboarding_provider.dart";
import "onboarding_page.dart";

class OnboardingPageView extends ConsumerWidget {
  const OnboardingPageView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(onboardingProvider.notifier);

    return Expanded(
      flex: 10,
      child: PageView(
        controller: provider.pageController,
        children: [
          OnboardingPage(provider.models[0]),
          OnboardingPage(provider.models[1]),
          // OnboardingPage(provider.models[2], isCustom: true),
        ],
      ),
    );
  }
}
