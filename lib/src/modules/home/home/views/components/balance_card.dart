import "package:flutter/material.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../configs/theme/app_colors.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "../../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../../reuseable/utils/extensions/context.dart";

class BalanceCard extends StatelessWidget {
  const BalanceCard({
    required this.title,
    required this.amount,
    required this.icon,
    required this.actionText,
    this.textColor = AppColors.black,
    this.backgroundColor = const Color(0xFFF7F7FC),
    this.hasGradient = false,
    super.key,
    this.showAccountDetails = false,
    this.amountColor,
    this.buttonBackgroundColor,
    this.actionTextColor,
  });

  final String title;
  final String amount;
  final String icon;
  final String actionText;
  final Color backgroundColor;
  final Color textColor;
  final Color? amountColor;
  final Color? buttonBackgroundColor;
  final Color? actionTextColor;
  final bool hasGradient;
  final bool showAccountDetails;

  @override
  Widget build(BuildContext context) {
    final balanceCardWidth = context.width * .8;
    final balanceCardHeight = context.height * .25;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 8, 8),
      child: DefaultTextStyle(
        style: const TextStyle(color: AppColors.white),
        child: Container(
          width: balanceCardWidth,
          height: balanceCardHeight,
          decoration: BoxDecoration(
            color: backgroundColor,
            border: Border.all(color: const Color(0xFFD9DBE9)),
            borderRadius: BorderRadius.circular(20),
            gradient: !hasGradient
                ? null
                : const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF010C4D),
                      Color(0xFF0384FF),
                    ],
                  ),
          ),
          child: Stack(
            children: [
              AppSvgImage(
                AppAssets.balanceCardAesthetics,
                width: balanceCardWidth,
                height: balanceCardHeight,
                fit: BoxFit.fitWidth,
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            AppSvgImage(icon),
                            Padding(
                              padding: const EdgeInsets.only(left: 12),
                              child: Text(
                                title,
                                style: TextStyle(
                                  color: textColor,
                                  fontSize:
                                      context.textTheme.bodySmall!.fontSize,
                                ),
                              ),
                            ),
                            Transform.flip(
                              flipX: true,
                              child: IconButton(
                                onPressed: () {},
                                visualDensity: VisualDensity.compact,
                                icon: const Icon(
                                  Icons.visibility_off_outlined,
                                ),
                                iconSize: 18,
                                color: amountColor ?? textColor,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            TextButton.icon(
                              onPressed: () {},
                              icon: Icon(
                                Icons.arrow_forward_ios,
                                size: 10,
                                color: textColor,
                              ),
                              iconAlignment: IconAlignment.end,
                              label: Text(
                                "Transaction History",
                                style: TextStyle(
                                  color: textColor,
                                  fontWeight: FontWeight.normal,
                                  fontSize:
                                      context.textTheme.bodySmall!.fontSize,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 32),
                      child: Text(
                        "₦$amount",
                        textAlign: TextAlign.start,
                        style: context.textTheme.headlineLarge?.copyWith(
                          color: amountColor ?? textColor,
                        ),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AppElevatedButton(
                          text: actionText,
                          shape: const StadiumBorder(),
                          backgroundColor: buttonBackgroundColor,
                          foregroundColor: actionTextColor,
                          onPressed: () {},
                        ),
                        if (showAccountDetails)
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              DropdownButton<String>(
                                underline: const SizedBox(),
                                alignment: Alignment.centerRight,
                                isDense: true,
                                value: "VFD",
                                items: ["VFD", "9 Payment Service Bank"]
                                    .map(
                                      (e) => DropdownMenuItem(
                                        alignment: AlignmentDirectional.center,
                                        value: e,
                                        child: Text(e),
                                      ),
                                    )
                                    .toList(),
                                onChanged: (v) {},
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(right: 8),
                                    child: Text(
                                      "0123456789",
                                      style: TextStyle(
                                        color: textColor,
                                      ),
                                    ),
                                  ),
                                  const Icon(
                                    Icons.copy,
                                    color: Color(0xFF054B99),
                                    size: 20,
                                  ),
                                ],
                              ),
                            ],
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
