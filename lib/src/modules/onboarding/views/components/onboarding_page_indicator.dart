import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/theme/app_colors.dart";
import "../../providers/onboarding_provider.dart";

class OnboardingPageIndicator extends ConsumerWidget {
  const OnboardingPageIndicator({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentPage = ref.watch(onboardingProvider);

    return Expanded(
      flex: 2,
      child: AnimatedOpacity(
        opacity: currentPage == 3 ? 0 : 1,
        duration: Durations.medium1,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (int i = 0; i < 3; i++)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: i == currentPage
                    ? const CircleAvatar(
                        radius: 7,
                        backgroundColor: Color(0xFF054B99),
                        child: CircleAvatar(
                          radius: 4,
                          backgroundColor: AppColors.white,
                        ),
                      )
                    : const CircleAvatar(
                        radius: 5,
                        backgroundColor: Color(0xFFA0A3BD),
                      ),
              ),
          ],
        ),
      ),
    );
  }
}
