import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";

class LivenessStartDialog extends ConsumerWidget {
  final VoidCallback onContinue;

  const LivenessStartDialog({required this.onContinue, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            CupertinoIcons.person_crop_circle_badge_checkmark,
            size: 60,
            color: Colors.blue,
          ),
          const SizedBox(height: 26),
          Text(
            "Please follow the instructions to complete the liveness check.",
            textAlign: TextAlign.center,
            style: context.textTheme.bodyLarge
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 30),
          AppElevatedButton(
            onPressed: onContinue,
            text: "Start",
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}
