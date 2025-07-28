import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../../reuseable/components/buttons/app_text_button.dart";
import "../../../../../reuseable/components/text_fields/app_text_field_dropdown.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";
import "../../../../../reuseable/utils/extensions/num_extension.dart";
import "../../../../home/home/providers/home_provider.dart";
import "../../provider/wallet_settings_provider.dart";

class LimitIncreaseDialog extends ConsumerWidget {
  const LimitIncreaseDialog({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(walletSettingsProvider);
    final hmProv = ref.read(homeProvider);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 18, right: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Request Limit Increase",
                style: context.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                onPressed: vm.closeLimitDialog,
                icon: const Icon(Icons.close),
              ),
            ],
          ),
        ),
        const Divider(),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 32),
                child: AppTextFieldDropdown(
                  label: "Single Transaction Limit",
                  value: vm.selectedTransactionLimit?.toString(),
                  items: vm.transactionLimitOptions
                      .map((i) => i.toString())
                      .toList(),
                  onChanged: (v) =>
                      vm.onTransactionLimitChanged(int.tryParse(v!)),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "Current single limit: ₦${hmProv.wallet?.data!.wallet.transactionLimit.toMoneyFormat}",
              ),
              Padding(
                padding: const EdgeInsets.only(top: 16, bottom: 32),
                child: Column(
                  spacing: 8,
                  children: [
                    AppTextFieldDropdown(
                      label: "Daily Transaction Limit",
                      value: vm.selectedDailyLimit?.toString(),
                      items: vm.dailyLimitOptions
                          .map((i) => i.toString())
                          .toList(),
                      onChanged: (v) =>
                          vm.onDailyLimitChanged(int.tryParse(v!)),
                    ),
                    Text(
                      "Current daily limit: ₦${ref.read(homeProvider).wallet?.data!.wallet.dailyTransactionLimit.toMoneyFormat}",
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const Divider(),
        Padding(
          padding: const EdgeInsets.only(right: 18, bottom: 16, top: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              AppTextButton(
                  onPressed: () => vm.closeLimitDialog(), text: "Cancel"),
              const SizedBox(width: 10),
              AppElevatedButton(
                text: "Send Request",
                shape: const StadiumBorder(),
                onPressed: () => vm.sendLimitIncreaseRequest(),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
