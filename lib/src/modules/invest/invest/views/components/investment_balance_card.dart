import "package:flutter/material.dart";

import "../../../../../configs/theme/app_colors.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "../../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";

class InvestmentBalanceCard extends StatelessWidget {
  const InvestmentBalanceCard({
    required this.text,
    required this.icon,
    required this.aestheticImage,
    required this.actionText,
    required this.amount,
    required this.backgroundColor,
    required this.onpressed,
    required this.textColor,
    super.key,
  });

  final String text;
  final String icon;
  final String aestheticImage;
  final String actionText;
  final String amount;
  final Color textColor;
  final Color backgroundColor;
  final void Function() onpressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 154,
      height: 200,
      decoration: BoxDecoration(
        color: backgroundColor.withValues(alpha: .7),
        border: Border.all(color: const Color(0xFFFCFCFC)),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            offset: const Offset(5, 4),
            blurRadius: 15,
            color: AppColors.black.withValues(alpha: .2),
          ),
        ],
      ),
      child: Stack(
        children: [
          Align(
            alignment: Alignment.bottomRight,
            child: AppSvgImage(aestheticImage),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: DefaultTextStyle(
              style: TextStyle(color: textColor),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Text(
                          text,
                          style: TextStyle(
                            fontSize:
                                context.textTheme.bodyMedium!.fontSize! - 2,
                          ),
                        ),
                      ),
                      AppSvgImage(icon),
                    ],
                  ),
                  Text(
                    "₦$amount",
                    style: TextStyle(
                      fontSize: context.textTheme.headlineSmall!.fontSize! - 3,
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: AppElevatedButton(
                      // fixedSize: const Size.fromWidth(90),
                      text: actionText,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      textStyle: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: context.textTheme.bodySmall!.fontSize!,
                      ),
                      onPressed: onpressed,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
