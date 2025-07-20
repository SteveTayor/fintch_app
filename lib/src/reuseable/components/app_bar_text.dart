import "package:flutter/material.dart";

class AppBarText extends StatelessWidget {
  const AppBarText(
    this.text, {
    this.fontSize = 20,
    super.key,
  });

  final String text;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(fontWeight: FontWeight.bold, fontSize: fontSize),
    );
  }
}
