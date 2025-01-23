import "package:flutter/material.dart";

import "../../../../../reuseable/utils/extensions/context_extension.dart";

class SummaryKeyValue extends StatelessWidget {
  const SummaryKeyValue(
    this.summaryKey,
    this.summaryValue, {
    this.fontSize,
    this.keyColor,
    super.key,
  });

  final String summaryKey;
  final String summaryValue;
  final double? fontSize;
  final Color? keyColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: DefaultTextStyle(
        style: context.textTheme.bodyLarge!,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text(
                summaryKey,
                style: TextStyle(
                  fontSize: fontSize,
                  color: keyColor,
                ),
              ),
            ),
            Flexible(
              child: Text(
                summaryValue,
                textAlign: TextAlign.right,
                style: TextStyle(
                  fontSize: fontSize,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
