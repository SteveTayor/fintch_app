import "package:flutter/material.dart";

import "../../../../../reuseable/utils/extensions/context_extension.dart";

class DateTimeRichText extends StatelessWidget {
  const DateTimeRichText({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          style: context.textTheme.bodyMedium?.copyWith(
            color: Colors.grey[800],
          ),
          children: [
            const TextSpan(text: "On "),
            TextSpan(
              text: "OCT 21, 2024 ",
              style: context.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.grey[800], // matches normal text color
              ),
            ),
            const TextSpan(text: "at "),
            TextSpan(
              text: "1:30 PM",
              style: context.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.grey[800], // matches normal text color
              ),
            ),
          ],
        ),
      ),
    );
  }
}
