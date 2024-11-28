import "package:flutter/material.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../reuseable/components/app_asset_image.dart";

class MailImage extends StatelessWidget {
  const MailImage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: AppAssetImage(AppAssets.verifyAcctImg),
      ),
    );
  }
}
