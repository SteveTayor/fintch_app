import "package:flutter/material.dart";

class VisibilityToggler extends StatelessWidget {
  const VisibilityToggler(this.isVisible, {required this.onToggle, super.key});

  final bool isVisible;
  final void Function() onToggle;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(isVisible ? Icons.visibility_off : Icons.visibility),
      color: const Color(0xff8F9098),
      iconSize: 23,
      focusNode: FocusNode(skipTraversal: true),
      onPressed: onToggle,
    );
  }
}
