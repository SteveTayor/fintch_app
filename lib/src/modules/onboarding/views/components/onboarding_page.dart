import "package:flutter/material.dart";

import "../../../../reuseable/components/app_asset_image.dart";
import "../../../../reuseable/components/app_svg_image.dart";
import "../../../../reuseable/utils/extensions/context_extension.dart";
import "../../models/onboarding_model.dart";

class OnboardingPage extends StatelessWidget {
  const OnboardingPage(this.model, {super.key, this.isCustom = false});

  final OnboardingModel model;
  final bool isCustom;

  @override
  Widget build(BuildContext context) {
    var texts = model.text.split(" ");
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
            child: Text.rich(
              TextSpan(
                style: context.textTheme.headlineLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF054B99),
                ),
                children: [
                  for (int i = 0; i < texts.length; i++)
                    if (model.keywords.contains(texts[i]))
                      TextSpan(
                        text: "${model.keywords.join(" ")}"
                            "${i == (texts.length - 2) ? "" : " "}",
                        style: const TextStyle(
                          color: Color(0xFF06A77D),
                          fontStyle: FontStyle.italic,
                        ),
                      )
                    else
                      TextSpan(
                        text: texts[i] == "returns." ? "." : "${texts[i]} ",
                      ),
                ],
              ),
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
