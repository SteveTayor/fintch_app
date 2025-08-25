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

  // Calculate appropriate font size based on text length and screen width
  double _getFontSize(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final textLength = option.name.length;

    // Base font size on screen width
    double baseFontSize = screenWidth > 400
        ? 14
        : screenWidth > 360
            ? 13
            : 12;

    // Adjust for text length
    if (textLength > 20) return baseFontSize - 2;
    if (textLength > 15) return baseFontSize - 1;
    if (textLength > 10) return baseFontSize;
    return baseFontSize + 1;
  }

  // Get optimal max lines based on text length
  int get _maxLines {
    if (option.name.length <= 10) return 2;
    if (option.name.length <= 20) return 3;
    return 4;
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(screenWidth > 360 ? 8 : 6),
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
            // Logo section - responsive size
            Container(
              height: screenWidth > 400
                  ? 45
                  : screenWidth > 360
                      ? 40
                      : 35,
              child: Center(
                child: provider.logoPath.contains(".svg")
                    ? AppSvgImage(
                        provider.logoPath,
                        width: screenWidth > 400
                            ? 45
                            : screenWidth > 360
                                ? 40
                                : 35,
                        height: screenWidth > 400
                            ? 45
                            : screenWidth > 360
                                ? 40
                                : 35,
                      )
                    : AppAssetImage(
                        provider.logoPath,
                        width: screenWidth > 400
                            ? 45
                            : screenWidth > 360
                                ? 40
                                : 35,
                        height: screenWidth > 400
                            ? 45
                            : screenWidth > 360
                                ? 40
                                : 35,
                        fit: BoxFit.fitWidth,
                      ),
              ),
            ),

            SizedBox(height: screenWidth > 360 ? 8 : 6),

            // Text section - flexible with proper clipping
            Expanded(
              child: Container(
                width: double.infinity,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    // Main name text with ClipRect to prevent overflow
                    Expanded(
                      child: ClipRect(
                        child: Container(
                          width: double.infinity,
                          child: Text(
                            option.name,
                            style: TextStyle(
                              fontSize: _getFontSize(context),
                              fontWeight: FontWeight.w600,
                              height: 1.1,
                            ),
                            textAlign: TextAlign.center,
                            maxLines: _maxLines,
                            overflow: TextOverflow
                                .visible, // Allow text to be clipped instead of ellipsis
                          ),
                        ),
                      ),
                    ),

                    // Description if available
                    if (option.description != null &&
                        option.description!.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      ClipRect(
                        child: Container(
                          width: double.infinity,
                          constraints: BoxConstraints(
                            maxHeight: screenWidth > 360 ? 20 : 16,
                          ),
                          child: Text(
                            option.description!,
                            style: TextStyle(
                              fontSize: screenWidth > 400
                                  ? 10
                                  : screenWidth > 360
                                      ? 9
                                      : 8,
                              color: Colors.grey.shade600,
                              height: 1.1,
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.visible,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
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
