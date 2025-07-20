import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/theme/app_colors.dart";
import "../../../../reuseable/components/app_bar_text.dart";
import "../../../../reuseable/components/app_scaffold.dart";
import "../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "redeem_amount_field.dart";
import "redeem_buttons.dart";
import "redeem_otp_field.dart";

class RedeemInvestmentScreen extends ConsumerStatefulWidget {
  const RedeemInvestmentScreen({super.key});
  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _RedeemInvestmentScreenState();
}

class _RedeemInvestmentScreenState
    extends ConsumerState<RedeemInvestmentScreen> {
  @override
  Widget build(BuildContext context) {
    return AppScaffold(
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
    );
  }
}
