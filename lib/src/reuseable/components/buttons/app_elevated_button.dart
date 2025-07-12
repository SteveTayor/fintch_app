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
    this.isEnabled = true, // Add this parameter
  });

  final Size? fixedSize;
  final TextStyle? textStyle;
  final EdgeInsetsGeometry? padding;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final String text;
  final void Function()? onPressed;
  final OutlinedBorder? shape;
  final bool isEnabled; // Add this field

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        padding: padding,
        fixedSize: fixedSize,
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
        disabledBackgroundColor: Colors.grey[300], // Light gray when disabled
        disabledForegroundColor:
            Colors.grey[600], // Darker gray text when disabled
        textStyle: textStyle,
        shape: shape ??
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(50),
            ),
      ),
      onPressed:
          isEnabled ? onPressed : null, // Disable when isEnabled is false
      child: Text(text),
    );
  }
}
