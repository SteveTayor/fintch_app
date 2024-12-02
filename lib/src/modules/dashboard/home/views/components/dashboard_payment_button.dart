import "package:flutter/material.dart";

import "../../../../../configs/theme/app_colors.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "../../../../../reuseable/utils/extensions/context.dart";

class DashboardPaymentButton extends StatelessWidget {
  const DashboardPaymentButton({
    required this.icon,
    required this.text,
    required this.onPressed,
    super.key,
  });

  final String icon;
  final String text;
  final void Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 90,
      height: 90,
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFD9DBE9)),
        borderRadius: BorderRadius.circular(10),
        color: const Color(0xFFF7F7FC),
        boxShadow: [
          BoxShadow(
            offset: const Offset(3, 3),
            blurRadius: 10,
            color: AppColors.black.withOpacity(.2),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AppSvgImage(
            icon,
            width: 50,
            height: 50,
          ),
          Text(
            "Fund Wallet",
            style: context.textTheme.labelSmall,
          ),
        ],
      ),
    );
  }
}
