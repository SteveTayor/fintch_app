import "package:flutter/material.dart";

import "../../../../reuseable/components/app_asset_image.dart";
import "../../../../reuseable/components/app_svg_image.dart";
import "../../../../reuseable/utils/extensions/context.dart";
import "../../models/onboarding_model.dart";

class OnboardingPage extends StatelessWidget {
  const OnboardingPage(this.model, {super.key, this.isCustom = false});

  final OnboardingModel model;
  final bool isCustom;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        if (isCustom)
          Center(
            child: AppSvgImage(model.aesthetic),
          ),
        AppAssetImage(
          model.image,
          width: context.width,
          fit: BoxFit.fitWidth,
        ),
        Align(
          alignment: Alignment.bottomRight,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              model.text,
              style: context.textTheme.headlineLarge,
            ),
          ),
        ),
        if (!isCustom)
          Center(
            child: AppSvgImage(model.aesthetic),
          ),
      ],
    );
  }
}
