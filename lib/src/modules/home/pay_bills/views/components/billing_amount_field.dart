import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/async_value/app_future_builder.dart";
import "../../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../../reuseable/providers/global_provider.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";
import "../../../../../reuseable/utils/extensions/string_extension.dart";
import "../../../../../reuseable/utils/show_text.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../../home/providers/home_provider.dart";
import "../../../transfer_funds/providers/currency_input_formatter.dart";
import "../../provider/billing_overview_provider.dart";
import "../../state/bill_model.dart";
import "../../state/billing_overview_state.dart";

class AmountField extends ConsumerWidget {
  final BillProvider provider;
  final BillingOverviewNotifier notifier;
  final BillingOverviewState state;

  const AmountField({
    required this.provider,
    required this.notifier,
    required this.state,
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wallet = ref.watch(homeProvider);
    final walletBalance =
        double.parse(wallet.wallet?.data?.wallet.availableBalance ?? "0");

    final globalState = ref.watch(globalProvider);
    final currentBalance =
        double.parse(globalState.walletBalance.value?.accountBalance ?? "0");

    // Comment: Update wallet balance in state if it differs from current balance.
    if (state.walletBalance != walletBalance) {
      Future.microtask(() {
        notifier.updateWalletBalance(walletBalance);
      });
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: AppTextField(
        label: provider.type == BillType.airtime
            ? "Enter amount"
            : "(autofilled) Amount",
        trailingLabel: AppFutureBuilder(
          state: globalState.walletBalance,
          loading: const Text("Loading..."),
          empty: Text(
              "Wallet Balance: ₦${walletBalance.toString().formatMoney ?? 0.00}"),
          onData: (balance) => Text(
            "Wallet Balance: ₦${walletBalance.toStringAsFixed(2)}",
            style: context.textTheme.bodyMedium?.copyWith(),
          ),
        ),
        hintText: "Enter Amount",
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        controller: notifier.amountCtrl,
        inputFormatters: [CurrencyTextInputFormatter()],
        onChanged: (value) {
          // if (provider.type == BillType.airtime && value != null) {
          //   notifier.updateCustomAmount(value);
          //   final parsedValue = double.tryParse(value);
          //   if (parsedValue != null && parsedValue > walletBalance) {
          //     showErrorText("Amount exceeds wallet balance");
          //   }
          // }
          final parsedValue = double.tryParse(value?.replaceAll(",", "") ?? "");
          if (provider.type == BillType.airtime ||
              provider.type == BillType.electricity) {
            notifier.updateCustomAmount(value!);

            final minimumAmount = state.selectedOption?.amount ?? 0;

            if (parsedValue != null) {
              if (parsedValue > walletBalance) {
                showErrorText("Amount exceeds wallet balance");
              } else if (provider.type == BillType.electricity &&
                  parsedValue < minimumAmount) {
                showErrorText(
                    "Minimum amount is ₦${minimumAmount.toStringAsFixed(2)}");
              }
            }
          }
        },
        // readOnly: provider.type != BillType.airtime,
        readOnly: !(provider.type == BillType.airtime ||
            provider.type == BillType.electricity),
        validator: (value) => provider.type == BillType.airtime
            ? Validator.instance.validateAmount(value, walletBalance)
            : null,
      ),
    );
  }
}
