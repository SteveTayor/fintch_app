import "package:flutter/material.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../reuseable/components/app_asset_image.dart";

class ResetPasswordHeader extends StatelessWidget {
  const ResetPasswordHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AppAssetImage(
        AppAssets.unloackedPadloc,
        // width: context.width * 0.5,
      ),
    );
  }
}
