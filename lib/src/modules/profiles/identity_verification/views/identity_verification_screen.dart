import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/app_scaffold.dart";
import "../../../../reuseable/components/profile_setup_app_bar.dart";
import "../../account_type/views/components/profile_setup_page_indicator.dart";
import "../providers/phonecapture_provider/phone_capture_provider.dart";
import "components/phone_capture_buttons.dart";
import "components/phone_capture_content.dart";

class PhotoCaptureScreen extends ConsumerWidget {
  static const routeName = "/photo_capture";
  const PhotoCaptureScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(photoCaptureProvider);

    return AppScaffold(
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
            SizedBox(height: 30),
            const ProfileSetupPageIndicator(1),
            SizedBox(height: 40),
            Center(
              child: Icon(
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
    );
  }
}
