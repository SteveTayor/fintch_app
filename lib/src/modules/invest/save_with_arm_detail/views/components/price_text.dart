import "package:flutter/material.dart";

import "../../../../../reuseable/utils/extensions/context_extension.dart";

class PriceText extends StatelessWidget {
  const PriceText({
    required this.text,
    required this.price,
    super.key,
  });

  final String text;
  final String price;

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        text: text,
        style:
            context.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
        children: [
          TextSpan(
            children: [
              TextSpan(
                text: " ₦$price",
                style: const TextStyle(color: Color(0xFF054B99)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
