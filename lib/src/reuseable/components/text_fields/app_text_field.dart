import "package:flutter/material.dart";
import "package:flutter/services.dart";

import "../../../configs/theme/app_colors.dart";
import "../../utils/extensions/context.dart";
import "../visibility_toggler.dart";

class AppTextField extends StatefulWidget {
  const AppTextField({
    super.key,
    this.label,
    this.labelInfo,
    this.hintText,
    this.errorText,
    this.readOnly = false,
    this.obscureText = false,
    this.textAlign = TextAlign.start,
    this.autovalidateMode = AutovalidateMode.onUserInteraction,
    this.keyboardType,
    this.textInputAction,
    this.style,
    this.controller,
    this.onTap,
    this.validator,
    this.onChanged,
    this.prefix,
    this.prefixIcon,
    this.suffixIcon,
    this.errorFontSize,
    this.textCapitalization = TextCapitalization.none,
    this.inputFormatters,
    this.suffix,
    this.maxLength,
    this.maxLengthEnforcement,
  });

  final String? label;
  final String? labelInfo;
  final String? hintText;
  final String? errorText;
  final bool readOnly;
  final TextEditingController? controller;
  final AutovalidateMode autovalidateMode;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final bool obscureText;
  final TextStyle? style;
  final void Function()? onTap;
  final String? Function(String?)? validator;
  final void Function(String?)? onChanged;
  final TextAlign textAlign;
  final double? errorFontSize;
  final TextCapitalization textCapitalization;
  final Widget? prefix;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final Widget? suffix;
  final List<TextInputFormatter>? inputFormatters;
  final int? maxLength;
  final MaxLengthEnforcement? maxLengthEnforcement;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  late bool isVisible;

  @override
  void initState() {
    super.initState();
    isVisible = widget.obscureText;
  }

  void toggleVisibility() {
    setState(() => isVisible = !isVisible);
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
              style: context.textTheme.bodyLarge?.copyWith(),
            ),
          ),
        Card(
          color: AppColors.white,
          elevation: .8,
          child: TextFormField(
            inputFormatters: widget.inputFormatters,
            key: widget.key,
            controller: widget.controller,
            autovalidateMode: widget.autovalidateMode,
            validator: widget.validator,
            onChanged: widget.onChanged,
            obscureText: isVisible,
            keyboardType: widget.keyboardType,
            textInputAction: widget.textInputAction,
            textCapitalization: widget.textCapitalization,
            obscuringCharacter: "*",
            readOnly: widget.readOnly,
            style: widget.style,
            textAlign: widget.textAlign,
            onTap: widget.onTap,
            onTapOutside: (event) =>
                FocusManager.instance.primaryFocus?.unfocus(),
            maxLength: widget.maxLength,
            maxLengthEnforcement: widget.maxLengthEnforcement,
            decoration: InputDecoration(
              errorText: widget.errorText,
              errorStyle: TextStyle(fontSize: widget.errorFontSize),
              hintText: widget.hintText,
              hintStyle: const TextStyle(color: Color(0xFF8F9098)),
              prefix: widget.prefix,
              prefixIcon: widget.prefixIcon,
              suffix: widget.suffix,
              suffixIcon: widget.obscureText
                  ? VisibilityToggler(
                      isVisible,
                      onToggle: toggleVisibility,
                    )
                  : widget.suffixIcon,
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
