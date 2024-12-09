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
    this.hasBorder = true,
    this.onFieldSubmitted,
    this.autoFocus = false,
    this.trailingLabel,
    this.makeLabelBold = false,
    this.fillColor,
    this.filled = false,
    this.contentPadding,
  });

  final String? label;
  final bool makeLabelBold;
  final String? trailingLabel;
  final String? labelInfo;
  final String? hintText;
  final String? errorText;
  final bool readOnly;
  final TextEditingController? controller;
  final AutovalidateMode autovalidateMode;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final bool obscureText;
  final bool hasBorder;
  final TextStyle? style;
  final void Function()? onTap;
  final String? Function(String?)? validator;
  final void Function(String?)? onChanged;
  final void Function(String)? onFieldSubmitted;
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
  final bool autoFocus;
  final bool filled;
  final Color? fillColor;
  final EdgeInsetsGeometry? contentPadding;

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
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  widget.label!,
                  textAlign: TextAlign.start,
                  style: context.textTheme.bodyLarge?.copyWith(
                    fontWeight: widget.makeLabelBold ? FontWeight.bold : null,
                  ),
                ),
                if (widget.trailingLabel != null)
                  Text(
                    widget.trailingLabel!,
                    textAlign: TextAlign.start,
                    style: context.textTheme.bodySmall?.copyWith(),
                  ),
              ],
            ),
          ),
        Card(
          color: AppColors.white,
          elevation: widget.hasBorder ? .8 : 0,
          child: TextFormField(
            inputFormatters: widget.inputFormatters,
            key: widget.key,
            controller: widget.controller,
            autovalidateMode: widget.autovalidateMode,
            validator: widget.validator,
            onChanged: widget.onChanged,
            onFieldSubmitted: widget.onFieldSubmitted,
            obscureText: isVisible,
            keyboardType: widget.keyboardType,
            textInputAction: widget.textInputAction,
            textCapitalization: widget.textCapitalization,
            obscuringCharacter: "*",
            autofocus: widget.autoFocus,
            readOnly: widget.readOnly,
            style: widget.style,
            textAlign: widget.textAlign,
            onTap: widget.onTap,
            onTapOutside: (event) =>
                FocusManager.instance.primaryFocus?.unfocus(),
            maxLength: widget.maxLength,
            maxLengthEnforcement: widget.maxLengthEnforcement,
            decoration: InputDecoration(
              contentPadding: widget.contentPadding ??
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              filled: widget.filled,
              fillColor: widget.fillColor,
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
                borderSide: !widget.hasBorder
                    ? BorderSide.none
                    : const BorderSide(
                        width: .9,
                        color: Color(0xFFCED4DA),
                      ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: !widget.hasBorder
                    ? BorderSide.none
                    : const BorderSide(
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
