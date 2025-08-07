import "package:flutter/material.dart";

import "../../../../../reuseable/components/app_asset_image.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "../../state/bill_model.dart";
import "../../state/payment_options_model.dart";

class PaymentOptionCard extends StatelessWidget {
  final PaymentOption option;
  final BillProvider provider;
  final bool isSelected;
  final VoidCallback? onTap;

  const PaymentOptionCard({
    required this.option,
    required this.provider,
    super.key,
    this.isSelected = false,
    this.onTap,
  });

  // Determine if text is long and needs more space
  bool get _hasLongText => option.name.length > 12;

  // Calculate appropriate font size based on text length
  double get _fontSize {
    if (option.name.length <= 8) return 14;
    if (option.name.length <= 15) return 12;
    return 10;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(
            color: isSelected ? Colors.blue : Colors.grey.shade200,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Logo section - fixed height
            Container(
              height: 40,
              child: Center(
                child: provider.logoPath.contains(".svg")
                    ? AppSvgImage(
                        provider.logoPath,
                        width: 40,
                        height: 40,
                      )
                    : AppAssetImage(
                        provider.logoPath,
                        width: 40,
                        height: 40,
                        fit: BoxFit.fitWidth,
                      ),
              ),
            ),

            const SizedBox(height: 8),

            // Text section - flexible
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  // Main name text
                  Text(
                    option.name,
                    style: TextStyle(
                      fontSize: _fontSize,
                      fontWeight: FontWeight.w600,
                      height: 1.1, // Tighter line height
                    ),
                    textAlign: TextAlign.center,
                    maxLines: _hasLongText ? 5 : 2,
                    // overflow: TextOverflow.ellipsis,
                  ),

                  // Description if available
                  if (option.description != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      option.description!,
                      style: TextStyle(
                        fontSize: 9,
                        color: Colors.grey.shade600,
                        height: 1.1,
                      ),
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Alternative: Card with Tooltip for long names
class PaymentOptionCardWithTooltip extends StatelessWidget {
  final PaymentOption option;
  final BillProvider provider;
  final bool isSelected;
  final VoidCallback? onTap;

  const PaymentOptionCardWithTooltip({
    required this.option,
    required this.provider,
    super.key,
    this.isSelected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isLongText = option.name.length > 15;

    return GestureDetector(
      onTap: onTap,
      child: Tooltip(
        message: isLongText ? option.name : "",
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(
              color: isSelected ? Colors.blue : Colors.grey.shade200,
              width: 2,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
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
              const SizedBox(height: 8),
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        option.name,
                        style: TextStyle(
                          fontSize: isLongText ? 11 : 14,
                          fontWeight: FontWeight.w600,
                          height: 1.2,
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (option.description != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          option.description!,
                          style: TextStyle(
                            fontSize: 9,
                            color: Colors.grey.shade600,
                          ),
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
