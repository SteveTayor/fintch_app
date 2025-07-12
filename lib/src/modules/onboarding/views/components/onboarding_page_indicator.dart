import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/theme/app_colors.dart";
import "../../providers/onboarding_provider.dart";

// class OnboardingPageIndicator extends ConsumerWidget {
//   const OnboardingPageIndicator({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final currentPage = ref.watch(onboardingProvider);

//     return Expanded(
//       flex: 2,
//       child: AnimatedOpacity(
//         opacity: currentPage == 3 ? 0 : 1,
//         duration: Durations.medium1,
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             for (int i = 0; i < 3; i++)
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 4),
//                 child: i == currentPage
//                     ? const CircleAvatar(
//                         radius: 7,
//                         backgroundColor: Color(0xFF054B99),
//                         child: CircleAvatar(
//                           radius: 4,
//                           backgroundColor: AppColors.white,
//                         ),
//                       )
//                     : const CircleAvatar(
//                         radius: 5,
//                         backgroundColor: Color(0xFFA0A3BD),
//                       ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }

class OnboardingPageIndicator extends ConsumerWidget {
  const OnboardingPageIndicator({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentPage = ref.watch(onboardingProvider);

    return Expanded(
      flex: 2,
      child: AnimatedOpacity(
        opacity: currentPage == 2 ? 0 : 1,
        duration: Durations.short1,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (int i = 0; i < 2; i++)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: i == currentPage ? 12 : 12,
                  height: 12,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    color: i == currentPage
                        ? const Color(0xFF054B99)
                        : const Color(0xFFA0A3BD),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
