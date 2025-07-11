import "package:flutter/material.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../reuseable/components/app_asset_image.dart";

class ForgotPasswordHeader extends StatelessWidget {
  const ForgotPasswordHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AppAssetImage(
        AppAssets.lockedPadlock,
        // width: context.width * 0.5,
      ),
    );
  }
}
