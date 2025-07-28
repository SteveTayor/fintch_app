import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/theme/app_colors.dart";
import "../../../../reuseable/components/app_bar_text.dart";
import "../../../../reuseable/components/app_scaffold.dart";
import "../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../reuseable/components/inactivity_wrapper.dart";
import "../provider/redeem_investment_provider.dart";
import "redeem_amount_field.dart";
import "redeem_buttons.dart";
import "redeem_otp_field.dart";

class RedeemInvestmentScreen extends ConsumerStatefulWidget {
  final String investmentId;

  const RedeemInvestmentScreen({super.key, required this.investmentId});

  @override
  ConsumerState<RedeemInvestmentScreen> createState() =>
      _RedeemInvestmentScreenState();
}

class _RedeemInvestmentScreenState
    extends ConsumerState<RedeemInvestmentScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref
          .read(redeemInvestmentProvider.notifier)
          .setInvestmentId(widget.investmentId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return InactivityWrapper(
      child: AppScaffold(
        appBar: AppBar(
          leading: const AppBarBackButton(),
          title: const AppBarText("REDEEM LENDA INVESTMENT"),
          centerTitle: true,
          backgroundColor: AppColors.white,
          elevation: 2,
        ),
        body: const Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              RedeemInvestmentAmountTextField(),
              RedeemInvestmentOtpTextField(),
              SizedBox(height: 16),
              RedeemInvestmentButtons(),
            ],
          ),
        ),
      ),
    );
  }
}
