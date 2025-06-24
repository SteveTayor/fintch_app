import "package:flutter/material.dart";

class AppBarText extends StatelessWidget {
  const AppBarText(
    this.text, {
    super.key,
  });

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(fontWeight: FontWeight.bold),
    );
  }
}
