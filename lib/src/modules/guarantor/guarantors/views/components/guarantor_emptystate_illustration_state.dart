import "package:flutter/material.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "../../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";

class GuarantorsEmptyStateWithIllustration extends StatelessWidget {
  const GuarantorsEmptyStateWithIllustration({
    required this.onAddGuarantor,
    super.key,
  });

  final VoidCallback onAddGuarantor;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppSvgImage(
              AppAssets.loanViewEmptyState,
              width: 200,
              height: 150,
            ),
            const SizedBox(height: 24),
            Text(
              "Build Your Trust Network",
              style: context.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w600,
                color: Colors.grey[800],
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Text(
              "Start by adding guarantors who know you well and can support your financial journey.",
              style: context.textTheme.bodyMedium?.copyWith(
                color: Colors.grey[600],
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            AppElevatedButton(
              text: "Add Guarantor",
              onPressed: onAddGuarantor,
              padding: const EdgeInsets.symmetric(
                horizontal: 32,
                vertical: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
