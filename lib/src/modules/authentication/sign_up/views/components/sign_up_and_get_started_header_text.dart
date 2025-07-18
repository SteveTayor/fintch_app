import "package:flutter/material.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";

class SignUpAndGetStartedHeaderText extends StatelessWidget {
  const SignUpAndGetStartedHeaderText({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 10),
          AppSvgImage(
            AppAssets.fullLogo,
            width: context.width * .045,
            height: context.height * .045,
          ),
          const SizedBox(height: 20),
          const Text(
            "Create an account to get started",
            textAlign: TextAlign.center,
            style: TextStyle(color: Color(0xFF14142B)),
          ),
        ],
      ),
    );
  }
}
