import "package:flutter/material.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../reuseable/components/text_fields/app_text_field_dropdown.dart";
import "../../../../reuseable/utils/extensions/context_extension.dart";
import "../../transfer_summary/views/transfer_summary_screen.dart";

class TransferFundsScreen extends StatelessWidget {
  static const routeName = "/transfer_funds";
  const TransferFundsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const AppBarBackButton(),
        centerTitle: true,
        title: const Text(
          "Transfer Funds",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(10),
          child: Divider(),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 16),
            child: Text("Enter bank account details"),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: AppTextField(
              label: "Account Number",
              makeLabelBold: true,
              hintText: "Enter beneficiary wallet number",
            ),
          ),
          AppTextFieldDropdown(
            label: "Bank",
            makeLabelBold: true,
            hintText: "Select Bank",
            items: const ["Opay", "Palmpay", "Wema/Alat"],
            onChanged: (v) {},
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: AppTextField(
              label: "Aduroja Oluwakemi",
              makeLabelBold: true,
              hintText: "Auto generated Account Name",
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Save  Beneficiary",
                style: context.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF054B99),
                ),
              ),
              Switch(value: false, onChanged: (v) {}),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: AppTextField(
              label: "Amount",
              makeLabelBold: true,
              trailingLabel: "Wallet Balance: ₦50,000.00 ",
              hintText: "Enter Amount",
            ),
          ),
          const AppTextField(
            label: "Add Narration",
            makeLabelBold: true,
            hintText: "Enter transaction narration",
          ),
          Padding(
            padding: const EdgeInsets.only(top: 48),
            child: AppElevatedButton(
              text: "Transfer",
              onPressed: () =>
                  navigator.pushNamed(TransferSummaryScreen.routeName),
            ),
          ),
        ],
      ),
    );
  }
}
