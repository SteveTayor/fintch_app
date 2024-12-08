import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../configs/theme/app_colors.dart";
import "../../providers/home_provider.dart";

class BalanceCardPageIndicator extends ConsumerWidget {
  const BalanceCardPageIndicator({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(homeProvider).currentIndex;

    return SizedBox(
      height: 20,
      child: Padding(
        padding: const EdgeInsets.only(right: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            for (int i = 0; i < 3; i++)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: i == currentIndex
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
