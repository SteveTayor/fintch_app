import "package:flutter/material.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";

class DocumentTitle extends StatelessWidget {
  const DocumentTitle(this.title, {super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, top: 12),
      child: Text(
        title,
        style:
            context.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
      ),
    );
  }
}
