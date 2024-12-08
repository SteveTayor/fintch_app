import "package:flutter/material.dart";

import "../../../configs/theme/app_colors.dart";
import "../../utils/extensions/context.dart";

class AppTextFieldDropdown extends StatefulWidget {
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

  @override
  State<AppTextFieldDropdown> createState() => _AppTextFieldDropdownState();
}

class _AppTextFieldDropdownState extends State<AppTextFieldDropdown> {
  String? value;

  @override
  void initState() {
    value = widget.value;
    super.initState();
  }

  void onChanged(String? value) {
    setState(() => this.value = value);
    widget.onChanged(value);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.label != null)
          Padding(
            padding: const EdgeInsets.only(left: 5, bottom: 4),
            child: Text(
              widget.label!,
              textAlign: TextAlign.start,
              style: context.textTheme.bodyLarge?.copyWith(
                fontWeight: widget.makeLabelBold ? FontWeight.bold : null,
              ),
            ),
          ),
        Card(
          color: AppColors.white,
          elevation: .8,
          child: DropdownButtonFormField<String>(
            key: widget.key,
            items: widget.items
                .map((i) => DropdownMenuItem(value: i, child: Text(i)))
                .toList(),
            value: value,
            hint: widget.hintText != null ? Text(widget.hintText!) : null,
            autovalidateMode: widget.autovalidateMode,
            validator: widget.validator,
            onChanged: widget.onChanged,
            style: widget.style,
            onTap: widget.onTap,
            alignment: Alignment.centerLeft,
            decoration: InputDecoration(
              // contentPadding: const EdgeInsets.only(),
              errorText: widget.errorText,
              errorStyle: TextStyle(fontSize: widget.errorFontSize),
              // hintText: widget.hintText,
              prefix: widget.prefix,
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
        ),
      ],
    );
  }
}
