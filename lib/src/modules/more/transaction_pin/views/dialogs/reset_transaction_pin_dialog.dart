import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "../../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";

import "../../provider/transaction_pin_provider.dart";

class ResetTransactionPinDialog extends ConsumerWidget {
  const ResetTransactionPinDialog({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(transactionPinProvider);

    return Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 32, bottom: 16),
            child: AppSvgImage(AppAssets.resetPinPadlockIcon),
          ),
          Text(
            "Confirm Reset Pin",
            style: context.textTheme.headlineSmall?.copyWith(
              color: const Color(0xFFED2E39),
              fontWeight: FontWeight.bold,
            ),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Text(
              "Are you sure you want to reset your transaction pin?",
              textAlign: TextAlign.center,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 16, bottom: 8),
            child: AppElevatedButton(
              text: provider.isLoading ? "Resetting..." : "Reset Pin",
              fixedSize: const Size.fromWidth(150),
              shape: const StadiumBorder(),
              onPressed: provider.isLoading
                  ? null
                  : () async {
                      await ref
                          .read(transactionPinProvider)
                          .resetTransactionPin(context);
                    },
            ),
          ),
          OutlinedButton(
            style: OutlinedButton.styleFrom(
              shape: const StadiumBorder(),
              fixedSize: const Size.fromWidth(150),
              side: const BorderSide(color: Color(0xFFED2E39)),
            ),
            onPressed: () => Navigator.of(context).pop(),
            child: const Text("No"),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}
