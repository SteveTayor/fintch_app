import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../reuseable/components/text_fields/pin_text_field.dart';
import '../../provider/top_up_investment_provider.dart';

class TopUpInvestmentPinBottomSheet extends ConsumerWidget {
  const TopUpInvestmentPinBottomSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(topUpInvestmentProvider.notifier);

    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: Text(
            "Input your PIN to request OTP",
            textAlign: TextAlign.center,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 24),
          child: PinTextField(
            label: "Input your PIN",
            onChanged: provider.onPinEntered,
            controller: provider.state.pinCtrl,
            autoFocus: true,
          ),
        ),
      ],
    );
  }
}
