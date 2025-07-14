import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../../reuseable/components/buttons/app_outlined_button.dart";
import "../../providers/phonecapture_provider/phone_capture_provider.dart";

class PhotoCaptureButtons extends ConsumerWidget {
  const PhotoCaptureButtons({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(photoCaptureProvider);

    return provider.livenessStarted
        ? const SizedBox.shrink() // Hide buttons during liveness check
        : Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                AppElevatedButton(
                  text: "Proceed",
                  isEnabled: true,
                  onPressed: () => provider.onProceed(context),
                ),
                const SizedBox(height: 20),
                AppOutlinedButton(
                  text: "Dismiss",
                  onPressed: provider.onDismiss,
                ),
                const SizedBox(height: 50),
              ],
            ),
          );
  }
}
