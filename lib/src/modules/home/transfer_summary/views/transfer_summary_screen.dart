import "package:flutter/material.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/bottom_nav_for_buttons.dart";
import "../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../invest/payment_summary/views/components/summary_key_value.dart";
import "../../transaction/views/transaction_screen.dart";

class TransferSummaryScreen extends StatelessWidget {
  static const routeName = "/transfer_summary";
  const TransferSummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
          onPressed: () => navigator.pushNamed(TransactionScreen.routeName),
        ),
      ),
      body: ListView(
        children: const [
          SummaryKeyValue("Account Number", "0123456789"),
          SummaryKeyValue("Account Name", "ADUROJA OLUWAKEMI"),
          SummaryKeyValue("Amount", "₦20,000.00"),
          SummaryKeyValue("Transaction fee", "₦0.00"),
          SummaryKeyValue("Note", "Gift"),
          Divider(),
          SummaryKeyValue("Total", "₦20,000.00"),
          Divider(),
        ],
      ),
    );
  }
}
