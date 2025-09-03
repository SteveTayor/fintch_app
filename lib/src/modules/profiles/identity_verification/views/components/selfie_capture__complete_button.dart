import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../account_type/views/account_type_screen.dart";
import "../../providers/phonecapture_provider/phone_capture_provider.dart";
import "../../providers/selfiecapture_complete_provider/selfie_capture_complete_provider.dart";
import "identity_verified_screen.dart";

class SelfieCaptureCompleteButton extends ConsumerWidget {
  const SelfieCaptureCompleteButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(selfieCaptureCompleteProvider);

    return Padding(
      padding: const EdgeInsets.only(bottom: 36),
      child: SafeArea(
        child: AppElevatedButton(
          text: "Continue",
          onPressed: () {
            ref.read(photoCaptureProvider.notifier).disposeCamera();
            ref.invalidate(photoCaptureProvider);
            // Navigator.pushReplacement(
            //   context,
            //   MaterialPageRoute(builder: (ctx) => const AccountTypeScreen()),
            // );
            provider.onContinue(context);
          },
        ),
      ),
    );
  }
}
