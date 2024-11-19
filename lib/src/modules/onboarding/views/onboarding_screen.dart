import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../reuseable/components/app_scaffold.dart";
import "../providers/onboarding_provider.dart";
import "components/onboarding_page.dart";
import "components/onboarding_page_indicator.dart";

class OnboardingScreen extends ConsumerWidget {
  static const routeName = "/onboarding";
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(onboardingProvider.notifier);

    return AppScaffold(
      body: Column(
        children: [
          Expanded(
            flex: 10,
            child: PageView(
              controller: provider.pageController,
              children: [
                OnboardingPage(provider.models[0]),
                OnboardingPage(provider.models[1]),
                OnboardingPage(provider.models[2], isCustom: true),
              ],
            ),
          ),
          const Expanded(
            flex: 2,
            child: OnboardingPageIndicator(),
          ),
        ],
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ElevatedButton(
            onPressed: () {},
            child: const Text("Get Started"),
          ),
          Row(
            children: [
              const Text("Already have an account?"),
              TextButton(
                onPressed: () {},
                child: const Text("Log in"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
