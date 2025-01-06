import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "../../../../configs/route_config.dart";
import "../../buttons/app_text_button.dart";

class TryAgainButton extends ConsumerWidget {
  const TryAgainButton(this.onTryAgain, {super.key});

  final void Function()? onTryAgain;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: AppTextButton(
        text: "Try Again",
        onPressed: onTryAgain ?? () => navigator.pop(),
      ),
    );
  }
}
