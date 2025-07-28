import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "../../../../../configs/route_config.dart";
import "../../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../../reuseable/components/buttons/app_text_button.dart";
import "../../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";
import "../../../../../reuseable/utils/show_text.dart";
import "../../../home/providers/home_provider.dart";

class GenerateWalletDialog extends ConsumerWidget {
  const GenerateWalletDialog({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(homeProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 16, right: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Generate Wallet E-Statement",
                  style: context.textTheme.bodyLarge
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                IconButton(
                  onPressed: () => navigator.pop(),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: Divider(),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: AppTextField(
              label: "Start Date",
              controller: provider.estatementStartDateCtrl,
              readOnly: true,
              style: const TextStyle(fontWeight: FontWeight.bold),
              prefixIcon: const Icon(
                Icons.calendar_month_outlined,
                color: Color(0xFF054B99),
              ),
              onTap: () => ref.read(homeProvider.notifier).pickEstatementDate(
                    context,
                    provider.estatementStartDateCtrl,
                  ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: AppTextField(
              label: "Stop Date",
              controller: provider.estatementEndDateCtrl,
              readOnly: true,
              style: const TextStyle(fontWeight: FontWeight.bold),
              prefixIcon: const Icon(
                Icons.calendar_month_outlined,
                color: Color(0xFF054B99),
              ),
              onTap: () => ref
                  .read(homeProvider.notifier)
                  .pickEstatementDate(context, provider.estatementEndDateCtrl),
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Divider(),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              AppTextButton(
                text: "Cancel",
                foregroundColor: const Color(0xFF6E7191),
                onPressed: () => navigator.pop(),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 12, right: 16),
                child: AppElevatedButton(
                  text: "Send Statement",
                  shape: const StadiumBorder(),
                  onPressed: () async {
                    final start = provider.estatementStartDateCtrl.text;
                    final end = provider.estatementEndDateCtrl.text;
                    if (start.isEmpty || end.isEmpty) {
                      showErrorText("Please select both start and end dates.");
                      return;
                    }
                    await ref.read(homeProvider.notifier).generateEstatement(
                          startDate: start,
                          endDate: end,
                        );
                    navigator.pop();
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
