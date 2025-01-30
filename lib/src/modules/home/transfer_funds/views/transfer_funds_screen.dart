import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../providers/transfer_funds_provider.dart";
import "components/account_name_text_field.dart";
import "components/account_number_text_field.dart";
import "components/amount_text_field.dart";
import "components/banks_dropdown.dart";
import "components/narration_text_field.dart";
import "components/save_beneficiary_switch.dart";
import "components/transfer_button.dart";

class TransferFundsScreen extends ConsumerWidget {
  static const routeName = "/transfer_funds";
  const TransferFundsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(transferFundsProvider);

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
      body: Form(
        key: provider.formKey,
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          children: const [
            Padding(
              padding: EdgeInsets.only(top: 16),
              child: Text("Enter bank account details"),
            ),
            AccountNumberTextField(),
            BanksDropdown(),
            AccountNameTextField(),
            SaveBeneficiarySwitch(),
            AmountTextField(),
            NarrationTextField(),
            TransferButton(),
          ],
        ),
      ),
    );
  }
}
