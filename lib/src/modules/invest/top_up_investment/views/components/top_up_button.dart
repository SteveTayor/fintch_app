import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../provider/top_up_investment_provider.dart";

class TopUpInvestmentButton extends ConsumerWidget {
  const TopUpInvestmentButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // final prov =
    //     ref.watch(topUpInvestmentProvider); // Watch the provider for changes
    final notifier = ref.read(topUpInvestmentProvider.notifier);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          SizedBox(height: 36),
          SizedBox(
            width: double.infinity,
            child: AppElevatedButton(
              text: "Invest Now",
              onPressed: () {
                notifier.onProceed(); // Call redeem from provider
              },
            ),
          ),
        ],
      ),
    );
  }
}
