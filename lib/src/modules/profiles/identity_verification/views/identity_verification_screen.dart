// import "package:flutter/cupertino.dart";
// import "package:flutter/material.dart";
// import "package:flutter_riverpod/flutter_riverpod.dart";

// import "../../../../configs/route_config.dart";
// import "../../../../reuseable/components/app_scaffold.dart";
// import "../../../../reuseable/components/profile_setup_app_bar.dart";
// import "../../account_type/views/components/profile_setup_page_indicator.dart";
// import "../providers/phonecapture_provider/phone_capture_provider.dart";
// import "components/phone_capture_buttons.dart";
// import "components/phone_capture_content.dart";

// class PhotoCaptureScreen extends ConsumerWidget {
//   static const routeName = "/photo_capture";
//   const PhotoCaptureScreen({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final provider = ref.read(photoCaptureProvider);

//     return AppScaffold(
//       onPopInvokedWithResult: (p0, p1) => provider.clear(),
//       appBar: ProfileSetupAppBar(
//         toolBarHeight: 320,
//         onBackPressed: () {
//           provider.clear();
//           navigator.pop();
//         },
//         index: 1,
//         extraWidget: Column(
//           children: [
//             SizedBox(height: 30),
//             const ProfileSetupPageIndicator(1),
//             SizedBox(height: 40),
//             Center(
//               child: Icon(
//                 CupertinoIcons.camera_fill,
//                 size: 80,
//                 color: Colors.grey[400],
//               ),
//             ),
//           ],
//         ),
//         text: "Photo Capture",
//         description:
//             "Your face needs to be visible against your information, please "
//             "make sure your head is inside the frame shown.",
//       ),
//       body: const Column(
//         children: [
//           Expanded(
//             child: PhotoCaptureContent(),
//           ),
//           PhotoCaptureButtons(),
//         ],
//       ),
//     );
//   }
// }

import "dart:async";

import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:permission_handler/permission_handler.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/app_scaffold.dart";
import "../../../../reuseable/components/inactivity_wrapper.dart";
import "../../../../reuseable/components/profile_setup_app_bar.dart";
import "../../../../reuseable/utils/extensions/context_extension.dart";
import "../../account_type/views/components/profile_setup_page_indicator.dart";
import "../providers/phonecapture_provider/phone_capture_provider.dart";
import "components/phone_capture_buttons.dart";
import "components/phone_capture_content.dart";

class PhotoCaptureScreen extends ConsumerWidget {
  static const routeName = "/photo_capture";
  const PhotoCaptureScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(photoCaptureProvider);

    // Initialize camera when screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final granted = await Permission.camera.request();
      if (granted.isGranted) {
        unawaited(provider.initializeCamera(context));
      } else {
        debugPrint("Camera permission denied at startup");
      }
    });

    return InactivityWrapper(
      child: AppScaffold(
        onPopInvokedWithResult: (p0, p1) => provider.clear(),
        appBar: ProfileSetupAppBar(
          toolBarHeight: 320,
          onBackPressed: () {
            provider.clear();
            navigator.pop();
          },
          index: 1,
          extraWidget: Column(
            children: [
              const SizedBox(height: 30),
              const ProfileSetupPageIndicator(1),
              const SizedBox(height: 40),
              Center(
                child: provider.livenessStarted
                    ? Text(
                        provider.actionPrompt,
                        style: context.textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.grey[700],
                        ),
                        textAlign: TextAlign.center,
                      )
                    : Icon(
                        CupertinoIcons.camera_fill,
                        size: 80,
                        color: Colors.grey[400],
                      ),
              ),
            ],
          ),
          text: "Photo Capture",
          description:
              "Your face needs to be visible against your information, please "
              "make sure your head is inside the frame shown.",
        ),
        body: const Column(
          children: [
            Expanded(
              child: PhotoCaptureContent(),
            ),
            PhotoCaptureButtons(),
          ],
        ),
      ),
    );
  }
}
