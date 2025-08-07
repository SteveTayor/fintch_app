import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../configs/app_assets.dart';
import '../../../../reuseable/components/app_svg_image.dart';
import '../../../../reuseable/components/async_value/app_future_builder.dart';
import '../../../../reuseable/components/text_fields/app_text_field.dart';
import '../../../../reuseable/providers/global_provider.dart';
import '../../../../reuseable/utils/extensions/context_extension.dart';
import '../../../../reuseable/utils/extensions/num_extension.dart';
import "../../../../reuseable/utils/extensions/string_extension.dart";
import '../../../../reuseable/utils/validators/validator.dart';
import '../../../home/home/providers/home_provider.dart';
import '../../../home/transfer_funds/providers/currency_input_formatter.dart';
import '../provider/redeem_investment_provider.dart';

class RedeemInvestmentAmountTextField extends ConsumerWidget {
  const RedeemInvestmentAmountTextField({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(redeemInvestmentProvider);
    final notifier = ref.read(redeemInvestmentProvider.notifier);
    // final prov = ref.read(redeemInvestmentProvider.notifier);

    final homeState = ref.watch(homeProvider);

    final globalState = ref.watch(globalProvider);
    final investmentBalance = homeState.investmentBalance ?? 0.0;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: AppTextField(
        label: "Amount",
        makeLabelBold: true,
        prefixIcon: Padding(
          padding: const EdgeInsets.only(left: 16, right: 10),
          child: AppSvgImage(
            AppAssets.amountIcon,
            width: 2,
            height: 1,
          ),
        ),
        trailingLabel: AppFutureBuilder(
          state: globalState.walletBalance,
          loading: const Text("Loading..."),
          empty: Text(
              "Available Balance: ₦${investmentBalance.toMoneyFormat ?? 0.00}"),
          onData: (balance) => Text(
            "Available Balance: ₦${investmentBalance.toMoneyFormat}",
            style: context.textTheme.bodySmall
                ?.copyWith(fontWeight: FontWeight.w600),
          ),
        ),
        hintText: "Enter Amount",
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        controller: state.amountCtrl,
        inputFormatters: [CurrencyTextInputFormatter()],
        validator: (amount) =>
            Validator.instance.validateAmount(amount, investmentBalance),
        // errorText: state.errorMessage,
        onChanged: (value) {
          notifier.state = notifier.state.copyWith(errorMessage: null);
        },
      ),
    );
  }
}
