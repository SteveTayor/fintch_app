import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/theme/app_colors.dart";
import "../providers/home_provider.dart";
import "components/balance_card.dart";
import "components/balance_card_page_indicator.dart";
import "components/home_app_bar.dart";
import "components/quick_button.dart";

class HomeView extends ConsumerWidget {
  const HomeView({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(homeProvider);
    return Scaffold(
      appBar: const HomeAppBar(),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          const BalanceCard(),
          const BalanceCardPageIndicator(),
          DecoratedBox(
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFFEFF0F6)),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: GridView.count(
                crossAxisCount: 3,
                childAspectRatio: 1.15,
                shrinkWrap: true,
                children: [
                  for (final button in provider.buttons)
                    QuickButton(
                      color: button.color,
                      text: button.text,
                      icon: button.icon,
                      iconColor: button.iconColor,
                      onTap: button.onTap,
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
