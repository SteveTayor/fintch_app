import "package:flutter/material.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";

class LoginAesthetics extends StatelessWidget {
  const LoginAesthetics({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: AppSvgImage(
        AppAssets.loginAesthetics,
        width: context.width,
      ),
    );
  }
}
