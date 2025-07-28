import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../reuseable/components/app_scaffold.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";
import "../../providers/processing_capture_provider/processing_capture_provider.dart";

class ProcessingSelfieScreen extends ConsumerWidget {
  static const routeName = "/processing_selfie";
  const ProcessingSelfieScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(processingSelfieProvider);

    return AppScaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Progress indicator
            Container(
              padding: const EdgeInsets.all(16),
              child: LinearProgressIndicator(
                value: provider.progress,
                backgroundColor: Colors.grey[300],
                valueColor: const AlwaysStoppedAnimation<Color>(Colors.blue),
              ),
            ),
            const SizedBox(height: 32),
            // Processing icon
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: Colors.blue[50],
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.camera_alt,
                size: 60,
                color: Colors.blue[700],
              ),
            ),
            const SizedBox(height: 32),
            // Processing text
            Text(
              "Processing Selfie",
              style: context.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Just a few more second",
              style: context.textTheme.bodyMedium?.copyWith(
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 80),
            // Logo
            AppSvgImage(
              AppAssets.fullLogo,
              width: context.width * 0.45,
              height: context.height * 0.045,
            ),
          ],
        ),
      ),
    );
  }
}
