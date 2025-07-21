import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../reuseable/components/buttons/app_elevated_button.dart';
import '../../provider/top_up_investment_provider.dart';

class TopUpInvestmentButton extends ConsumerWidget {
  const TopUpInvestmentButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(topUpInvestmentProvider);
    final notifier = ref.read(topUpInvestmentProvider.notifier);
    final prov = ref.watch(topUpInvestmentProvider.notifier);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          // if (state.errorMessage != null) ...[
          //   Text(
          //     state.errorMessage!,
          //     style: const TextStyle(color: Colors.red, fontSize: 14),
          //   ),
          //   const SizedBox(height: 8),
          // ],
          const SizedBox(height: 36),
          SizedBox(
            width: double.infinity,
            child: AppElevatedButton(
              text: "Invest Now",
              onPressed: prov.isEnabled ? notifier.onProceed : null,
            ),
          ),
        ],
      ),
    );
  }
}
