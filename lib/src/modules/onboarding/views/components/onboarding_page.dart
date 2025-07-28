import "package:flutter/material.dart";

import "../../../../configs/app_assets.dart";
import "../../../../reuseable/components/app_asset_image.dart";
import "../../../../reuseable/components/app_svg_image.dart";
import "../../../../reuseable/utils/extensions/context_extension.dart";
import "../../models/onboarding_model.dart";

// class OnboardingPage extends StatelessWidget {
//   const OnboardingPage(this.model, {super.key, this.isCustom = false});

//   final OnboardingModel model;
//   final bool isCustom;

//   @override
//   Widget build(BuildContext context) {
//     var texts = model.text.split(" ");
//     return Stack(
//       children: [
//         if (isCustom)
//           Center(
//             child: AppSvgImage(model.aesthetic),
//           ),
//         AppAssetImage(
//           model.image,
//           width: context.width,
//           fit: BoxFit.fitWidth,
//         ),
//         Align(
//           alignment: Alignment.bottomRight,
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 16),
//             child: Text.rich(
//               TextSpan(
//                 style: context.textTheme.headlineLarge?.copyWith(
//                   fontWeight: FontWeight.bold,
//                   color: const Color(0xFF054B99),
//                 ),
//                 children: [
//                   for (int i = 0; i < texts.length; i++)
//                     if (model.keywords.contains(texts[i]))
//                       TextSpan(
//                         text: "${model.keywords.join(" ")}"
//                             "${i == (texts.length - 2) ? "" : " "}",
//                         style: const TextStyle(
//                           color: Color(0xFF06A77D),
//                           fontStyle: FontStyle.italic,
//                         ),
//                       )
//                     else
//                       TextSpan(
//                         text: texts[i] == "returns." ? "." : "${texts[i]} ",
//                       ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//         if (!isCustom)
//           Center(
//             child: AppSvgImage(model.aesthetic),
//           ),
//       ],
//     );
//   }
// }
class OnboardingPage extends StatelessWidget {
  const OnboardingPage(this.model, {super.key, this.isCustom = false});

  final OnboardingModel model;
  final bool isCustom;

  @override
  Widget build(BuildContext context) {
    var texts = model.text.split(" ");

    // For the first page (MSME) - circular image with blue border
    if (model.text.contains("MSME")) {
      return Column(
        children: [
          // Image section with circular border
          Expanded(
            flex: 10,
            child: Center(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(.5),
                      blurRadius: 4,
                      spreadRadius: 5,
                      offset: const Offset(12, 16),
                    ),
                  ],
                ),
                child: Container(
                  width: 324,
                  height: 328,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    // color: const Color(0xFFFFFFFF),
                    // border: Border.all(
                    //   color: const Color(0xFF054B99),
                    //   // width: 6,
                    // ),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.transparent,
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0xFF054B99),
                        blurRadius: 1,
                        spreadRadius: 5,
                        offset: Offset(8, 8),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(0),
                    child: ClipOval(
                      child: AppAssetImage(
                        model.image,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Text section
          Expanded(
            flex: 3,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text.rich(
                    TextSpan(
                      style: context.textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: 28,
                        color: const Color(0xFF054B99),
                        height: 1.3,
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
                              text:
                                  texts[i] == "returns." ? "." : "${texts[i]} ",
                            ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    }

    // For the second page (Trade Lenda) - overlay logo and text on image
    else {
      return Stack(
        children: [
          // Background image with overlay
          AppAssetImage(
            model.image,
            width: context.width,
            height: context.height,
            fit: BoxFit.fitWidth,
          ),

          // Gradient overlay
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  // Colors.white,
                  Colors.white.withOpacity(0.2),
                  // Colors.black.withOpacity(.),
                  // Colors.black.withOpacity(.2),
                  // Colors.white.withOpacity(0.1),
                ],
              ),
            ),
          ),

          // Trade Lenda logo and text overlay
          Positioned(
            top: 60,
            left: 100,
            right: 100,
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.9),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: AppSvgImage(
                  AppAssets.fullLogo,
                  width: 182,
                  height: 50,
                ),
              ),
            ),
          ),

          // Bottom text
          Align(
            alignment: Alignment.bottomRight,
            child: Text.rich(
              TextSpan(
                style: context.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 28,
                  color: const Color(0xFF054B99),
                  height: 1.3,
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
              textAlign: TextAlign.center,
            ),
          ),
        ],
      );
    }
  }
}
