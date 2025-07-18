import "package:flutter/material.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";

class LoginHeaderText extends StatelessWidget {
  const LoginHeaderText({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: Column(
        children: [
          const SizedBox(height: 40),
          AppSvgImage(
            AppAssets.fullLogo,
            width: context.width * .045,
            height: context.height * .045,
          ),
        ],
      ),
      // Text(
      //   "Login",
      //   style: context.textTheme.displayMedium
      //       ?.copyWith(fontWeight: FontWeight.bold),
      // ),
    );
  }
}
