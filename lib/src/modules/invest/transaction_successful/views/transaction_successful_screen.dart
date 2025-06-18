import "package:flutter/material.dart";

import "../../../../configs/app_assets.dart";
import "../../../../reuseable/components/app_svg_image.dart";
import "../../../../reuseable/utils/extensions/context_extension.dart";

class TransactionSuccessfulScreen extends StatelessWidget {
  static const routeName = "/transaction_successful";
  const TransactionSuccessfulScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
        children: [
          // Check image
          Padding(
            padding: const EdgeInsets.only(top: 64),
            child: Center(
              child: Center(
                child: AppSvgImage(
                  AppAssets.successCheckmark,
                ),
              ),
            ),
          ),
          const SizedBox(height: 30),

          // Transaction successful text
          Center(
            child: Text(
              "Transaction successful",
              style: context.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 20),

          // Success message
          Center(
            child: Text(
              "Your investment transaction has been\n"
              "successfully processed.\n\n"
              "Your account will be credited in\n"
              "24 hours",
              style: context.textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
