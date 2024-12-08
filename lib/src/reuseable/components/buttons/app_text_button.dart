import "package:flutter/material.dart";

class AppTextButton extends StatelessWidget {
  const AppTextButton({
    required this.text,
    required this.onPressed,
    super.key,
    this.foregroundColor,
  });

  final String text;
  final Color? foregroundColor;
  final void Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: TextButton.styleFrom(
        foregroundColor: foregroundColor,
      ),
      onPressed: onPressed,
      child: Text(text),
    );
  }
}
