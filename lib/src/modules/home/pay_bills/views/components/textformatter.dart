import 'package:flutter/services.dart';

class NigerianPhoneFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    String text = newValue.text;

    // Remove leading 0 only if it's the first character
    if (text.startsWith('0')) {
      text = text.substring(1);
    }

    // Ensure only digits and max 10 characters
    final filtered = text
        .replaceAll(RegExp(r'[^\d]'), '')
        .substring(0, text.length.clamp(0, 10));

    return TextEditingValue(
      text: filtered,
      selection: TextSelection.collapsed(offset: filtered.length),
    );
  }
}
