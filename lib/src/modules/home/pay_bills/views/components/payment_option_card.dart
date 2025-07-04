import 'package:flutter/material.dart';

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
    super.key,
    required this.option,
    required this.provider,
    this.isSelected = false,
    this.onTap,
  });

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
          mainAxisAlignment: MainAxisAlignment.center,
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
            Flexible(
              child: Text(
                option.name,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            if (option.description != null)
              Flexible(
                child: Text(
                  option.description!,
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.grey.shade600,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
