import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../configs/theme/app_colors.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";
import "../../providers/phonecapture_provider/phone_capture_provider.dart";

class PhotoCaptureContent extends ConsumerWidget {
  const PhotoCaptureContent({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(photoCaptureProvider);

    return Padding(
      padding: const EdgeInsets.only(left: 36, top: 10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          // Camera preview container
          // Container(
          //   width: double.infinity,
          //   height: context.height * 0.4,
          //   decoration: BoxDecoration(
          //     color: Colors.grey[300],
          //     borderRadius: BorderRadius.circular(16),
          //   ),
          //   child: provider.isProcessing
          //       ? const Center(
          //           child: CircularProgressIndicator(),
          //         )
          //       : Stack(
          //           children: [
          //             // Camera preview would go here
          //             Center(
          //               child: Icon(
          //                 CupertinoIcons.camera_fill,
          //                 size: 80,
          //                 color: Colors.grey[600],
          //               ),
          //             ),
          //             // Face detection overlay
          //             Center(
          //               child: Container(
          //                 width: 200,
          //                 height: 260,
          //                 decoration: BoxDecoration(
          //                   border: Border.all(
          //                     color: Colors.white,
          //                     width: 3,
          //                   ),
          //                   borderRadius: BorderRadius.circular(120),
          //                 ),
          //               ),
          //             ),
          //           ],
          //         ),
          // ),
          // const SizedBox(height: 24),
          // Recommendation text
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              // color: Colors.blue[50],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 10,
              children: [
                Text(
                  "We Recommend That You:",
                  style: context.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                Icon(
                  CupertinoIcons.lightbulb_fill,
                  color: AppColors.primary,
                  size: 20,
                ),
                const SizedBox(width: 16),
                Text(
                  "Stay in a brightly lit environment",
                  style: context.textTheme.bodyMedium,
                ),
                const SizedBox(height: 8),
                Icon(
                  CupertinoIcons.eyeglasses,
                  color: AppColors.primary,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  "Remove glasses, hat, face masks or any other face covering",
                  style: context.textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
