import "package:flutter/material.dart";

class StatusChip extends StatelessWidget {
  const StatusChip({
    this.text,
    this.backgroundColor,
    this.borderColor,
    this.textColor,
    super.key,
  });

  final String? text;
  final Color? backgroundColor;
  final Color? borderColor;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(
        text ?? "Pending",
        style: TextStyle(color: textColor ?? const Color(0xFFF4B740)),
      ),
      backgroundColor: backgroundColor ?? const Color(0xFFFDF1D9),
      shape: StadiumBorder(
        side: BorderSide(color: borderColor ?? const Color(0xFFF9D794)),
      ),
    );
  }
}
