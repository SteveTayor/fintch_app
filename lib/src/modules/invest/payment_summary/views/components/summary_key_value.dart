import "../../../../../reuseable/utils/extensions/context.dart";
import "package:flutter/material.dart";

class SummaryKeyValue extends StatelessWidget {
  const SummaryKeyValue(
    this.summaryKey,
    this.summaryValue, {
    super.key,
  });

  final String summaryKey;
  final String summaryValue;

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
              child: Text(summaryKey),
            ),
            Flexible(
              child: Text(
                summaryValue,
                textAlign: TextAlign.right,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
