import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";

class IdentityVerifiedContent extends ConsumerWidget {
  const IdentityVerifiedContent({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Progress indicator
          // Container(
          //   padding: const EdgeInsets.all(16),
          //   child: LinearProgressIndicator(
          //     value: 1.0, // Complete
          //     backgroundColor: Colors.grey[300],
          //     valueColor: const AlwaysStoppedAnimation<Color>(Colors.blue),
          //   ),
          // ),
          const SizedBox(height: 12),
          // Success icon with checkmark
          AppSvgImage(
            AppAssets.successCheckmark,
            width: context.width * 0.15,
            height: context.height * 0.15,
          ),
          const SizedBox(height: 32),
          // Success text
          Text(
            "Identity Verified",
            style: context.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: Colors.teal[700],
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}
