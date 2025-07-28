import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/theme/app_colors.dart";
import "../../../../reuseable/components/app_bar_text.dart";
import "../../../../reuseable/components/app_scaffold.dart";
import "../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../reuseable/components/inactivity_wrapper.dart";
import "../../../../reuseable/providers/global_provider.dart";
import "../provider/top_up_investment_provider.dart";
import "components/select_account_field.dart";
import "components/topUp_amount.dart";
import "components/top_up_button.dart";

class InvestmentTopUpScreen extends ConsumerStatefulWidget {
  final String investmentId;

  const InvestmentTopUpScreen({super.key, required this.investmentId});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _InvestmentTopUpStateScreen();
}

class _InvestmentTopUpStateScreen extends ConsumerState<InvestmentTopUpScreen> {
  @override
  void initState() {
    super.initState();

    ref.read(globalProvider.notifier).repeatedlyCallBalance();
    Future.microtask(() {
      ref
          .read(topUpInvestmentProvider.notifier)
          .setInvestmentId(widget.investmentId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return InactivityWrapper(
      child: AppScaffold(
        appBar: AppBar(
          leading: const AppBarBackButton(),
          title: const AppBarText("LENDA INVESTMENT TOP-UP"),
          centerTitle: true,
          backgroundColor: AppColors.white,
          elevation: 2,
        ),
        body: const Padding(
          padding: EdgeInsets.symmetric(vertical: 16),
          child: Column(
            children: [
              // Add your text fields and buttons here
              SelectAccountField(),
              SizedBox(height: 16),
              TopUpAmountTextField(),
              TopUpInvestmentButton(),
            ],
          ),
        ),
      ),
    );
  }
}
