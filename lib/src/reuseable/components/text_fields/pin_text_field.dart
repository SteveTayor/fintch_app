import "package:flutter/material.dart";
import "package:pinput/pinput.dart";

import "../../utils/extensions/context_extension.dart";

class PinTextField extends StatelessWidget {
  const PinTextField({
    this.length = 4,
    this.controller,
    this.validator,
    this.onChanged,
    super.key,
    this.label,
    this.textAlign = TextAlign.start,
    this.obscureText = true,
    this.autoFocus = false,
  });

  final int length;
  final String? label;
  final void Function(String)? onChanged;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final TextAlign textAlign;
  final bool obscureText;
  final bool autoFocus;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (label != null)
          Center(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(
                label!,
                textAlign: textAlign,
                style: context.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        Center(
          child: Pinput(
            length: length,
            controller: controller,
            validator: validator,
            onChanged: onChanged,
            obscureText: obscureText,
            autofocus: autoFocus,
            obscuringWidget: const Text(
              "*",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 22,
              ),
            ),
            defaultPinTheme: PinTheme(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: const Color(0xFFC5C6CC),
                ),
              ),
            ),
            focusedPinTheme: PinTheme(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: const Color(0xFF007AFF),
                  width: 1.5,
                ),
              ),
            ),
            errorPinTheme: PinTheme(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Colors.red,
                  width: 1.5,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
