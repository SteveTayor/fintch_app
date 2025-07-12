import "package:flutter/material.dart";

class AppOutlinedButton extends StatelessWidget {
  const AppOutlinedButton({
    required this.text,
    this.fixedSize,
    this.onPressed,
    super.key,
    this.backgroundColor,
    this.foregroundColor,
    this.shape,
    this.textStyle,
    this.padding,
    this.isEnabled = true,
  });

  final Size? fixedSize;
  final TextStyle? textStyle;
  final EdgeInsetsGeometry? padding;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final String text;
  final void Function()? onPressed;
  final OutlinedBorder? shape;
  final bool isEnabled;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      style: ElevatedButton.styleFrom(
        padding: padding,
        fixedSize: fixedSize,
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor ?? Colors.grey.shade400,
        textStyle: textStyle,
        shape: shape ??
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
      ),
      onPressed: isEnabled ? onPressed : null,
      child: Text(text),
    );
  }
}
