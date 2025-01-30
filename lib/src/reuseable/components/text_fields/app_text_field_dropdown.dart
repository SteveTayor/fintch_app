import "package:flutter/material.dart";

import "../../utils/extensions/context_extension.dart";

class AppTextFieldDropdown extends StatelessWidget {
  const AppTextFieldDropdown({
    required this.items,
    required this.onChanged,
    this.value,
    super.key,
    this.label,
    this.hintText,
    this.errorText,
    this.obscureText = false,
    this.autovalidateMode = AutovalidateMode.onUserInteraction,
    this.style,
    this.onTap,
    this.validator,
    this.prefix,
    this.suffixIcon,
    this.errorFontSize,
    this.makeLabelBold = false,
    this.contentPadding,
  });

  final String? value;
  final List<String> items;
  final String? label;
  final bool makeLabelBold;
  final String? hintText;
  final String? errorText;
  final AutovalidateMode autovalidateMode;
  final bool obscureText;
  final TextStyle? style;
  final void Function()? onTap;
  final String? Function(String?)? validator;
  final void Function(String?) onChanged;
  final double? errorFontSize;
  final Widget? prefix;
  final Widget? suffixIcon;
  final EdgeInsetsGeometry? contentPadding;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (label != null)
          Padding(
            padding: const EdgeInsets.only(left: 5, bottom: 4),
            child: Text(
              label!,
              textAlign: TextAlign.start,
              style: context.textTheme.bodyMedium?.copyWith(
                fontWeight: makeLabelBold ? FontWeight.bold : null,
              ),
            ),
          ),
        DropdownButtonFormField<String>(
          isExpanded: true,
          items: items
              .map((i) => DropdownMenuItem(value: i, child: Text(i)))
              .toList(),
          value: value,
          hint: hintText != null ? Text(hintText!) : null,
          autovalidateMode: autovalidateMode,
          validator: validator,
          onChanged: onChanged,
          style: style,
          onTap: onTap,
          alignment: Alignment.centerLeft,
          decoration: InputDecoration(
            contentPadding: contentPadding ??
                const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            errorText: errorText,
            errorStyle: TextStyle(fontSize: errorFontSize),
            // hintText: widget.hintText,
            prefix: prefix,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                width: .9,
                color: Color(0xFFCED4DA),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                width: .9,
                color: Color(0xFFCED4DA),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
