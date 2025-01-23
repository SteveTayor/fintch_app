import "package:flutter/material.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";

class LoanApplicationWidget extends StatelessWidget {
  const LoanApplicationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: context.width * .7,
        height: context.height * .15,
        decoration: BoxDecoration(
          // color: Colors.pink,
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white),
                // Light neutral background for icon
                color: const Color(0xFFE8EBF2),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 5),
                    // Light neutral background for icon
                    color: const Color(0xFFE8EBF2),
                  ),
                  child: Center(
                    child: AppSvgImage(AppAssets.loanBoxIcon),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Loan Application",
              style: context.textTheme.bodyLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
