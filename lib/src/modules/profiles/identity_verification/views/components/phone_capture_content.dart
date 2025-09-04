import "package:camera/camera.dart";
import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../configs/theme/app_colors.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";
import "../../providers/phonecapture_provider/phone_capture_provider.dart";

class PhotoCaptureContent extends ConsumerWidget {
  const PhotoCaptureContent({super.key});

  Color _getBorderColor(LivenessStatus status) {
    switch (status) {
      case LivenessStatus.green:
        return Colors.green;
      case LivenessStatus.red:
        return Colors.red;
      case LivenessStatus.grey:
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(photoCaptureProvider);

    // This will kick off startVerification() once the preview is on‑screen
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   if (provider.livenessStarted && !provider.verificationStarted) {
    //     ref.read(photoCaptureProvider.notifier).startVerification();
    //   }
    // });
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   final controller = provider.cameraController;
    //   if (provider.livenessStarted &&
    //       !provider.verificationStarted &&
    //       controller != null &&
    //       controller.value.isInitialized) {
    //     ref.read(photoCaptureProvider.notifier).startVerification();
    //   }
    // });

    return Padding(
      padding: const EdgeInsets.only(left: 36, top: 10, right: 36),
      child: Column(
        children: [
          if (!provider.livenessStarted) ...[
            // Initial recommendation view
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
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
                  const Icon(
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
                  const Icon(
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
          ] else ...[
            // Liveness check view
            Center(
              child: Container(
                width: double.infinity,
                height: context.height * 0.4,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: provider.cameraController != null &&
                        provider.cameraController!.value.isInitialized
                    // Camera is ready → show the circular preview + border
                    ? Stack(
                        children: [
                          Center(
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                              width: 300,
                              height: 300,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color:
                                      _getBorderColor(provider.currentStatus),
                                  width: 3,
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(4),
                                child: ClipOval(
                                  child: FittedBox(
                                    fit: BoxFit.cover,
                                    child: SizedBox(
                                      width: 300,
                                      height: 300,
                                      child: Transform(
                                        alignment: Alignment.center,
                                        transform: Matrix4.identity()
                                          ..scale(-1.0, 1.0, 1.0),
                                        child: CameraPreview(
                                            provider.cameraController!),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      )
                    // Still initializing → spinner
                    : const Center(child: CircularProgressIndicator()),
              ),
            ),
            const SizedBox(height: 24),
            Center(
              child: Text(
                provider.actionPrompt,
                style: context.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[700],
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

          // Center(
          //   child: Text(
          //     provider.actionPrompt,
          //     style: context.textTheme.bodyLarge?.copyWith(
          //       fontWeight: FontWeight.bold,
          //       color: Colors.grey[700],
          //     ),
          //     textAlign: TextAlign.center,
          //   ),
          // ),
//
//class PhotoCaptureContent extends ConsumerWidget {
//   const PhotoCaptureContent({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final provider = ref.watch(photoCaptureProvider);

//     return Padding(
//       padding: const EdgeInsets.only(left: 36, top: 10),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.start,
//         children: [
//           // Camera preview container
//           // Container(
//           //   width: double.infinity,
//           //   height: context.height * 0.4,
//           //   decoration: BoxDecoration(
//           //     color: Colors.grey[300],
//           //     borderRadius: BorderRadius.circular(16),
//           //   ),
//           //   child: provider.isProcessing
//           //       ? const Center(
//           //           child: CircularProgressIndicator(),
//           //         )
//           //       : Stack(
//           //           children: [
//           //             // Camera preview would go here
//           //             Center(
//           //               child: Icon(
//           //                 CupertinoIcons.camera_fill,
//           //                 size: 80,
//           //                 color: Colors.grey[600],
//           //               ),
//           //             ),
//           //             // Face detection overlay
//           //             Center(
//           //               child: Container(
//           //                 width: 200,
//           //                 height: 260,
//           //                 decoration: BoxDecoration(
//           //                   border: Border.all(
//           //                     color: Colors.white,
//           //                     width: 3,
//           //                   ),
//           //                   borderRadius: BorderRadius.circular(120),
//           //                 ),
//           //               ),
//           //             ),
//           //           ],
//           //         ),
//           // ),
//           // const SizedBox(height: 24),
//           // Recommendation text
//           Container(
//             padding: const EdgeInsets.all(16),
//             decoration: BoxDecoration(
//               // color: Colors.blue[50],
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               spacing: 10,
//               children: [
//                 Text(
//                   "We Recommend That You:",
//                   style: context.textTheme.titleSmall?.copyWith(
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 const SizedBox(height: 16),
//                 Icon(
//                   CupertinoIcons.lightbulb_fill,
//                   color: AppColors.primary,
//                   size: 20,
//                 ),
//                 const SizedBox(width: 16),
//                 Text(
//                   "Stay in a brightly lit environment",
//                   style: context.textTheme.bodyMedium,
//                 ),
//                 const SizedBox(height: 8),
//                 Icon(
//                   CupertinoIcons.eyeglasses,
//                   color: AppColors.primary,
//                   size: 20,
//                 ),
//                 const SizedBox(width: 8),
//                 Text(
//                   "Remove glasses, hat, face masks or any other face covering",
//                   style: context.textTheme.bodyMedium,
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
