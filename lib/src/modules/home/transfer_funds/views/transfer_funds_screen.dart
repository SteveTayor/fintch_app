import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../reuseable/components/inactivity_wrapper.dart";
import "../../../../reuseable/providers/global_provider.dart";
import "../../../../services/inactivity/inactivity_service.dart";
import "../providers/transfer_funds_provider.dart";
import "components/account_name_text_field.dart";
import "components/account_number_text_field.dart";
import "components/amount_text_field.dart";
import "components/banks_dropdown.dart";
import "components/narration_text_field.dart";
import "components/save_beneficiary_switch.dart";
import "components/transfer_button.dart";

class TransferFundsScreen extends ConsumerStatefulWidget {
  static const routeName = "/transfer_funds";
  const TransferFundsScreen({super.key});

  @override
  ConsumerState<TransferFundsScreen> createState() =>
      _TransferFundsScreenState();
}

class _TransferFundsScreenState extends ConsumerState<TransferFundsScreen> {
  bool _hasLoaded = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_hasLoaded) {
      _hasLoaded = true;
      // to Trigger wallet balance fetch
      ref.read(globalProvider.notifier).repeatedlyCallBalance();
      // ref.read(transferFlowProvider.notifier).initializeFlow();
    }
  }

  @override
  void dispose() {
    // Clean up inactivity service when app is disposed
    InactivityService.instance.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = ref.read(transferFundsProvider);

    return InactivityWrapper(
      child: Scaffold(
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
              SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }
}
