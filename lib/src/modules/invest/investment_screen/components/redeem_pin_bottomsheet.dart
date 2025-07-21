import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../reuseable/components/text_fields/pin_text_field.dart';
import '../provider/redeem_investment_provider.dart';

class RedeemInvestmentPinBottomSheet extends ConsumerWidget {
  const RedeemInvestmentPinBottomSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(redeemInvestmentProvider.notifier);
    final state = ref.watch(redeemInvestmentProvider);
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: Text(
            "Input your PIN to redeem investment",
            textAlign: TextAlign.center,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 24),
          child: PinTextField(
            label: "Input your PIN",
            onChanged: provider.onPinEntered,
            controller: state.pinCtrl,
            autoFocus: true,
            length: 4,
          ),
        ),
      ],
    );
  }
}
