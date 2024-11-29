import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

class ProfileSetupPageIndicator extends ConsumerWidget {
  const ProfileSetupPageIndicator({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: AnimatedOpacity(
        opacity: 0 == 3 ? 0 : 1,
        duration: Durations.medium1,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (int i = 0; i < 4; i++)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2),
                child: i == 0
                    ? Container(
                        width: 30,
                        height: 5,
                        decoration: BoxDecoration(
                          color: const Color(0xFF054B99),
                          borderRadius: BorderRadius.circular(5),
                        ),
                      )
                    : Container(
                        width: 13,
                        height: 5,
                        decoration: BoxDecoration(
                          color: const Color(0xFFA0A3BD),
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
              ),
          ],
        ),
      ),
    );
  }
}
