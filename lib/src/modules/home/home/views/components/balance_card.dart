import "package:flutter/material.dart";
import "package:flutter/services.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../configs/theme/app_colors.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "../../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";
import "../../../../../reuseable/utils/show_text.dart";

class BalanceCard extends StatelessWidget {
  const BalanceCard({
    required this.title,
    required this.amount,
    required this.icon,
    required this.actionText,
    required this.onToggleBalanceVisibility,
    required this.onActionButtonPressed,
    required this.onTransactionHistory,
    required this.label,
    this.textColor = AppColors.black,
    this.backgroundColor = const Color(0xFFF7F7FC),
    this.hasGradient = false,
    super.key,
    this.showAccountDetails = false,
    this.accountNumber,
    this.amountColor,
    this.buttonBackgroundColor,
    this.actionTextColor,
    this.isVisible = false,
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
  final String? accountNumber;
  final void Function() onToggleBalanceVisibility;
  final void Function() onActionButtonPressed;
  final void Function() onTransactionHistory;
  final bool isVisible;
  final String label;

  Future<void> _copyAccountNumber() async {
    await Clipboard.setData(ClipboardData(text: accountNumber!));
    showText("Account number Copied!");
  }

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
                        Expanded(
                          child: Row(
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
                              Flexible(
                                child: Transform.flip(
                                  flipX: true,
                                  child: IconButton(
                                    onPressed: onToggleBalanceVisibility,
                                    visualDensity: VisualDensity.compact,
                                    icon: Icon(
                                      isVisible
                                          ? Icons.remove_red_eye_outlined
                                          : Icons.visibility_off_outlined,
                                      size: 18,
                                      color: amountColor ?? textColor,
                                    ),
                                    iconSize: 18,
                                    color: amountColor ?? textColor,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            TextButton.icon(
                              onPressed: onTransactionHistory,
                              icon: Icon(
                                Icons.arrow_forward_ios,
                                size: 10,
                                color: textColor,
                              ),
                              iconAlignment: IconAlignment.end,
                              label: Text(
                                "${label}  History",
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
                      padding: const EdgeInsets.only(bottom: 0),
                      child: Text(
                        "₦$amount",
                        textAlign: TextAlign.start,
                        style: context.textTheme.headlineMedium?.copyWith(
                          color: amountColor ?? textColor,
                        ),
                      ),
                    ),
                    // Fixed reflow issue: Use Stack with positioned elements
                    SizedBox(
                      height: 40, // Fixed height to prevent vertical reflow
                      child: Stack(
                        children: [
                          // Button always positioned on the left
                          Align(
                            alignment: Alignment.centerLeft,
                            child: AppElevatedButton(
                              text: actionText,
                              shape: const StadiumBorder(),
                              backgroundColor: buttonBackgroundColor,
                              foregroundColor: actionTextColor,
                              onPressed: onActionButtonPressed,
                            ),
                          ),
                          // Account details positioned on the right with smooth transitions
                          Align(
                            alignment: Alignment.centerRight,
                            child: AnimatedOpacity(
                              opacity: showAccountDetails ? 1.0 : 0.0,
                              duration: const Duration(milliseconds: 200),
                              child: showAccountDetails
                                  ? Row(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Column(
                                          mainAxisSize: MainAxisSize.min,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.end,
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                right: 8,
                                              ),
                                              child: Text(
                                                "VFD",
                                                style: TextStyle(
                                                  color: textColor,
                                                ),
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  right: 8),
                                              child: Text(
                                                accountNumber ?? '',
                                                style: TextStyle(
                                                  color: textColor,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        Material(
                                          type: MaterialType.transparency,
                                          child: InkWell(
                                            onTap: _copyAccountNumber,
                                            borderRadius:
                                                BorderRadius.circular(4),
                                            child: const Padding(
                                              padding: EdgeInsets.all(2),
                                              child: Icon(
                                                Icons.copy,
                                                color: Color(0xFF054B99),
                                                size: 20,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    )
                                  : const SizedBox.shrink(),
                            ),
                          ),
                        ],
                      ),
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
