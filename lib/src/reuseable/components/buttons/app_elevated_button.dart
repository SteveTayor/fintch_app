import "package:flutter/material.dart";

class AppElevatedButton extends StatelessWidget {
  const AppElevatedButton({
    required this.text,
    this.fixedSize,
    this.onPressed,
    super.key,
    this.backgroundColor,
    this.foregroundColor,
    this.shape,
    this.textStyle,
    this.padding,
  });

  final Size? fixedSize;
  final TextStyle? textStyle;
  final EdgeInsetsGeometry? padding;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final String text;
  final void Function()? onPressed;
  final OutlinedBorder? shape;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        padding: padding,
        fixedSize: fixedSize,
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
        textStyle: textStyle,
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
