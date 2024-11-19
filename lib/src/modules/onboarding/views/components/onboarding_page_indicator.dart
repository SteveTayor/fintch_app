import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../providers/onboarding_provider.dart";

class OnboardingPageIndicator extends ConsumerWidget {
  const OnboardingPageIndicator({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentPage = ref.watch(onboardingProvider);

    return AnimatedOpacity(
      opacity: currentPage == 3 ? 0 : 1,
      duration: Durations.medium1,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (int i = 0; i < 3; i++)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: CircleAvatar(
                radius: 5,
                backgroundColor: i == currentPage
                    ? const Color(0xFF01B409)
                    : const Color(0xFFD9D9D9),
              ),
            ),
        ],
      ),
    );
  }
}
