import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../../reuseable/components/inactivity_wrapper.dart";
import "../../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";
import "../../../../../reuseable/utils/extensions/num_extension.dart";
import "../../provider/seected_investment_provider.dart";

class InvestmentplanEnterAmountScreen extends ConsumerWidget {
  static const routeName = "/enter_amount";

  const InvestmentplanEnterAmountScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedState = ref.watch(selectedInvestmentProvider);
    final notifier = ref.read(selectedInvestmentProvider.notifier);

    return InactivityWrapper(
      child: Scaffold(
        appBar: AppBar(
          leading: const AppBarBackButton(),
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              "Enter Amount ${selectedState.plan != null ? ' for ${selectedState.plan!.title}' : ''}",
              style: TextStyle(
                color: const Color(0xFF6E7191),
                fontWeight: FontWeight.bold,
                fontSize: context.textTheme.headlineSmall!.fontSize! - 3,
              ),
              textAlign: TextAlign.center,
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: AppTextField(
                controller: notifier.amountController,
                hintText: "₦0.00",
                textAlign: TextAlign.center,
                style: context.textTheme.headlineSmall,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.done,
                hasBorder: false,
                autoFocus: true,
                onChanged: notifier.setAmount,
                onFieldSubmitted: (_) => notifier.submit(),
              ),
            ),
            if (!selectedState.isValid && selectedState.errorMessage != null)
              Text(
                selectedState.errorMessage!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.red),
              ),
            Text(
              selectedState.plan != null
                  ? "Basic Limit: ₦${selectedState.plan!.amountRange?.minAmount!.toMoneyFormat ?? '0.00'} - Max: ₦${selectedState.plan!.amountRange!.maxAmount?.toMoneyFormat ?? 'No Limit'}"
                  : "No plan selected",
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
