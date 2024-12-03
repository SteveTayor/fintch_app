import "package:flutter/material.dart";

class QuickButtonModel {
  final Color color;
  final Color iconColor;
  final String icon;
  final String text;
  final void Function()? onTap;

  const QuickButtonModel({
    required this.color,
    required this.iconColor,
    required this.icon,
    required this.text,
    this.onTap,
  });
}
