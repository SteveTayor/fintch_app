import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/app_scaffold.dart";
import "selfie_capture__complete_button.dart";
import "selfie_capture_complete_content.dart";

class SelfieCaptureCompleteScreen extends ConsumerWidget {
  static const routeName = "/selfie_capture_complete";
  const SelfieCaptureCompleteScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return const AppScaffold(
      body: Column(
        children: [
          Expanded(
            child: SelfieCaptureCompleteContent(),
          ),
          SelfieCaptureCompleteButton(),
        ],
      ),
    );
  }
}
