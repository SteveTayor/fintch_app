import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../configs/app_assets.dart';
import '../../../../../reuseable/components/app_svg_image.dart';
import '../../../../../reuseable/components/async_value/app_future_builder.dart';
import '../../../../../reuseable/components/text_fields/app_text_field.dart';
import '../../../../../reuseable/providers/global_provider.dart';
import '../../../../../reuseable/utils/extensions/num_extension.dart';
import "../../../../../reuseable/utils/extensions/string_extension.dart";
import '../../../../../reuseable/utils/validators/validator.dart';
import '../../../../home/home/providers/home_provider.dart';
import '../../../../home/transfer_funds/providers/currency_input_formatter.dart';
import '../../provider/top_up_investment_provider.dart';

class TopUpAmountTextField extends ConsumerWidget {
  const TopUpAmountTextField({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(topUpInvestmentProvider);
    final notifier = ref.read(topUpInvestmentProvider.notifier);
    final globalState = ref.watch(globalProvider);
    final provider = ref.watch(homeProvider);
    var walletBalance =
        double.parse(provider.wallet?.data!.wallet.availableBalance ?? "0");

    final currentBalance = double.tryParse(
            globalState.walletBalance.value?.accountBalance ?? "0") ??
        0.0;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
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
              "Wallet Balance: ₦${walletBalance.toString().formatMoney ?? 0.00}"),
          onData: (balance) => Text(
            "Wallet Balance: ₦${globalState.walletBalance.value?.accountBalance.formatMoney ?? "0"}",
          ),
        ),
        hintText: "Enter Amount",
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        controller: state.amountCtrl,
        inputFormatters: [CurrencyTextInputFormatter()],
        validator: (amount) =>
            Validator.instance.validateAmount(amount, currentBalance),
        // errorText: state.errorMessage,
        onChanged: (value) {
          notifier.state = notifier.state.copyWith(errorMessage: null);
        },
      ),
    );
  }
}
