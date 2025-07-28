import "package:flutter/material.dart";

import "../../configs/app_assets.dart";
import "app_svg_image.dart";

class PhonePrefixIcon extends StatelessWidget {
  const PhonePrefixIcon({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(width: 10),
        const Text("  "),
        AppSvgImage(AppAssets.nigerianFlagIcon),
        const Icon(Icons.arrow_drop_down),
        Container(
          height: 15,
          width: 2,
          color: Colors.grey.withValues(alpha: .8),
        ),
        const Text(" +234  "),
        const Text("  "),
      ],
    );
  }
}
