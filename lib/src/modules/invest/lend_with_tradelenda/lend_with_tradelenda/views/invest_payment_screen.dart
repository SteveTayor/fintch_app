import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../../reuseable/components/inactivity_wrapper.dart";
import "../../../../../reuseable/components/text_fields/app_text_field_dropdown.dart";
import "../../../../../reuseable/utils/extensions/num_extension.dart";
import "../../../../home/home/providers/home_provider.dart";
import "../../../payment_summary/views/components/summary_key_value.dart";
import "../../provider/investment_summary_provider.dart";
import "../../provider/seected_investment_provider.dart";

class InvestmentPaymentSummaryScreen extends ConsumerWidget {
  static const routeName = "/investment_payment_summary";

  const InvestmentPaymentSummaryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedState = ref.watch(selectedInvestmentProvider);
    final investSummaryProvider = ref.watch(investmentSummaryProvider);
    final plan = selectedState.plan;
    final amount = double.tryParse(
          selectedState.amount!,
        ) ??
        0.0;
    const fee = 0.0;
    final total = amount + fee;

    final walletNumber =
        ref.watch(homeProvider).wallet?.data?.wallet.walletIdAccountNumber ??
            "";

    return InactivityWrapper(
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Payment Summary"),
          leading: const AppBarBackButton(),
        ),
        body: Padding(
          padding: const EdgeInsets.only(top: 24, left: 16, right: 16),
          child: ListView(
            children: [
              const SizedBox(height: 20),
              SummaryKeyValue("Investment Plan", plan?.title ?? ""),
              SummaryKeyValue("Wallet  No", walletNumber),
              const SummaryKeyValue("Investment tenor (months)", ""),
              AppTextFieldDropdown(
                label: "",
                hintText: "Select tenor",
                value: investSummaryProvider.selectedTenor,
                items: InvestmentSummaryProvider.tenors,
                onChanged: ref.read(investmentSummaryProvider).onTenorChanged,
                validator: (v) => v == null ? "Required" : null,
              ),
              SummaryKeyValue("Amount", "₦${amount.toMoneyFormat}"),
              SummaryKeyValue("Transaction fee", "₦${fee.toMoneyFormat}"),
              const Divider(),
              SummaryKeyValue("Total", "₦${total.toMoneyFormat}"),
              const Divider(),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 64,
                ),
                child: AppElevatedButton(
                  text: "Confirm",
                  onPressed: investSummaryProvider.onProceed,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
