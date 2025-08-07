import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "../../../../../reuseable/components/async_value/app_future_builder.dart";
import "../../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../../reuseable/providers/global_provider.dart";
import "../../../../../reuseable/utils/extensions/string_extension.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../../home/providers/home_provider.dart";
import "../../providers/currency_input_formatter.dart";
import "../../providers/transfer_funds_provider.dart";

class AmountTextField extends ConsumerWidget {
  const AmountTextField({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(transferFundsProvider);
    var wallet = ref.watch(homeProvider);
    var walletBalance =
        double.parse(wallet.wallet?.data!.wallet.availableBalance ?? "0");
    var state = ref.watch(globalProvider);
    var currentBalance =
        double.parse(state.walletBalance.value?.accountBalance ?? "0");

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: AppTextField(
        label: "Amount",
        makeLabelBold: true,
        prefixIcon: Padding(
          padding: const EdgeInsets.only(
            left: 16,
            right: 10,
          ),
          child: AppSvgImage(
            AppAssets.amountIcon,
            width: 2,
            height: 1,
          ),
        ),
        trailingLabel: AppFutureBuilder(
          state: state.walletBalance,
          loading: const Text("Loading..."),
          empty: Text(
              "Wallet Balance: ₦${walletBalance.toString().formatMoney ?? 0.00}"),
          onData: (balance) => Text(
            "Wallet Balance: ₦${walletBalance.toString().formatMoney}",
          ),
        ),
        hintText: "Enter Amount",
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        controller: provider.amountCtrl,
        inputFormatters: [CurrencyTextInputFormatter()],
        validator: (amount) =>
            Validator.instance.validateAmount(amount, walletBalance),
      ),
    );
  }
}
