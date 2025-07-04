import "package:flutter/material.dart";

import "../../../../../configs/theme/app_colors.dart";
import "../../../../../reuseable/components/app_asset_image.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "../../state/bill_model.dart";

class BillProviderCard extends StatelessWidget {
  final BillProvider provider;
  final bool isSelected;
  final VoidCallback? onTap;

  const BillProviderCard({
    super.key,
    required this.provider,
    this.isSelected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // onTap: provider.isActive ? onTap : null,
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.grey.shade50,
          border: Border.all(
            color: isSelected ? Colors.blue : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                if (provider.logoPath.contains(".svg")) ...[
                  AppSvgImage(
                    provider.logoPath,
                    width: 40,
                    height: 40,
                  ),
                ] else ...[
                  AppAssetImage(
                    provider.logoPath,
                    width: 40,
                    height: 40,
                    fit: BoxFit.fitWidth,
                  ),
                ],
                // if (!provider.isActive)
                //   Container(
                //     width: 40,
                //     height: 40,
                //     decoration: BoxDecoration(
                //       color: Colors.black.withOpacity(0.6),
                //       borderRadius: BorderRadius.circular(8),
                //     ),
                //     child: const Icon(
                //       Icons.close,
                //       color: Colors.white,
                //       size: 20,
                //     ),
                //   ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              provider.name,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Colors.black,
                //  provider.isActive ? Colors.black : Colors.grey,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
