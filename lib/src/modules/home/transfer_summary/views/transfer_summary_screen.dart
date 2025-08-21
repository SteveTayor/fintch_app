import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../reuseable/components/bottom_nav_for_buttons.dart";
import "../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../reuseable/components/inactivity_wrapper.dart";
import "../../../invest/payment_summary/views/components/summary_key_value.dart";
import "../../transfer_funds/providers/transfer_funds_provider.dart";
import "../providers/transfer_summary_provider.dart";

class TransferSummaryScreen extends ConsumerWidget {
  static const routeName = "/transfer_summary";
  const TransferSummaryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tfProvider = ref.read(transferFundsProvider);
    final provider = ref.read(transferSummaryProvider);

    return InactivityWrapper(
      child: Scaffold(
        appBar: AppBar(
          leading: const AppBarBackButton(),
          centerTitle: true,
          title: const Text(
            "Transfer Summary",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        bottomNavigationBar: BottomNavForButtons(
          height: 100,
          child: AppElevatedButton(
            text: "Proceed",
            onPressed: provider.onProceed,
          ),
        ),
        body: ListView(
          children: [
            SummaryKeyValue(
                "Account Number", tfProvider.accountNumberCtrl.text),
            SummaryKeyValue("Account Name", tfProvider.accountNameCtrl.text),
            SummaryKeyValue("Amount", "₦${tfProvider.amountCtrl.text}"),
            const SummaryKeyValue("Transaction fee", "₦10.00"),
            SummaryKeyValue("Note", tfProvider.narrationCtrl.text),
            const Divider(),
            SummaryKeyValue("Total", "₦${tfProvider.amountCtrl.text}"),
            const Divider(),
          ],
        ),
      ),
    );
  }
}
