import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../reuseable/components/buttons/app_elevated_button.dart';
import '../provider/redeem_investment_provider.dart';

class RedeemInvestmentButtons extends ConsumerWidget {
  const RedeemInvestmentButtons({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(redeemInvestmentProvider);
    final prov = ref.watch(redeemInvestmentProvider.notifier);
    final notifier = ref.read(redeemInvestmentProvider.notifier);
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: AppElevatedButton(
                  text: "Get OTP",
                  isEnabled: prov.canRequestOtp,
                  onPressed: notifier.requestOtp,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: AppElevatedButton(
                  text: "Redeem Now",
                  isEnabled: prov.isEnabled,
                  onPressed: notifier.onProceed,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
