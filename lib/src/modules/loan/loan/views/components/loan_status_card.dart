import "package:flutter/material.dart";

import "../../../../../configs/theme/app_colors.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";

class LoanStatusCard extends StatelessWidget {
  const LoanStatusCard({
    required this.text,
    required this.amount,
    required this.icon,
    required this.backgroundImage,
    this.textColor = AppColors.white,
    super.key,
  });

  final String text;
  final String amount;
  final String icon;
  final String backgroundImage;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 150,
      height: 170,
      child: Stack(
        children: [
          AppSvgImage(
            backgroundImage,
            fit: BoxFit.cover,
            width: MediaQuery.of(context).size.width * 0.4,
            height: 170,
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: DefaultTextStyle(
              style: TextStyle(
                color: textColor,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "$text\nLoans",
                        style: TextStyle(
                          fontSize: context.textTheme.bodySmall!.fontSize,
                        ),
                      ),
                      AppSvgImage(icon),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: Text(
                      "₦$amount",
                      style: TextStyle(
                        fontSize: context.textTheme.bodyMedium!.fontSize!,
                        fontWeight: FontWeight.bold,
                      ),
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
