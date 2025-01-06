import "package:flutter/material.dart";

import "../../../../configs/app_assets.dart";
import "../../app_svg_image.dart";

class ErrorIcon extends StatelessWidget {
  const ErrorIcon({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: AppSvgImage(AppAssets.errorIcon),
    );
  }
}
