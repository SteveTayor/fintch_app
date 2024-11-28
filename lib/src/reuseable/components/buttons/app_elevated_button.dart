import "package:flutter/material.dart";

class AppElevatedButton extends StatelessWidget {
  const AppElevatedButton({
    required this.text,
    required this.onPressed,
    super.key,
    this.backgroundColor,
    this.foregroundColor,
    this.shape,
  });

  final Color? backgroundColor;
  final Color? foregroundColor;
  final String text;
  final void Function() onPressed;
  final OutlinedBorder? shape;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
        shape: shape ??
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
      ),
      onPressed: onPressed,
      child: Text(text),
    );
  }
}
