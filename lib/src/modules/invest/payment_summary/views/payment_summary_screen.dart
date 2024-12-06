import "package:flutter/material.dart";

import "../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../reuseable/utils/open_bottom_sheet.dart";
import "bottom_sheets/payment_method/payment_method_bottom_sheet.dart";
import "components/summary_key_value.dart";

class PaymentSummaryScreen extends StatelessWidget {
  static const routeName = "/payment_summary";
  const PaymentSummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const AppBarBackButton(),
        centerTitle: true,
        title: const Text(
          "Payment Summary",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.only(top: 24),
        children: [
          const SummaryKeyValue("Investment", "Aggressive Growth Fund"),
          const SummaryKeyValue("Wallet  No", "1015689"),
          const SummaryKeyValue("Amount", "₦20,000.00"),
          const SummaryKeyValue("Transaction fee", "₦52.00"),
          const Divider(),
          const SummaryKeyValue("Total", "₦20,052.00"),
          const Divider(),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 64,
            ),
            child: AppElevatedButton(
              text: "Confirm",
              onPressed: () => openBottomSheet(
                sheet: const PaymentMethodBottomSheet(),
                height: 450,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
