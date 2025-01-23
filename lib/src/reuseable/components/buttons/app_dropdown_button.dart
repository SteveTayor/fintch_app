import "package:flutter/material.dart";

import "../../utils/extensions/context_extension.dart";

class AppDropdownButton extends StatefulWidget {
  const AppDropdownButton({
    required this.items,
    required this.onChanged,
    super.key,
    this.value,
    this.style,
  });

  final List<String> items;
  final String? value;
  final void Function(String?) onChanged;
  final TextStyle? style;

  @override
  State<AppDropdownButton> createState() => _AppDropdownButtonState();
}

class _AppDropdownButtonState extends State<AppDropdownButton> {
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
    return DropdownButton<String>(
      underline: const SizedBox(),
      alignment: Alignment.centerRight,
      isDense: true,
      value: value,
      items: widget.items
          .map(
            (e) => DropdownMenuItem(
              alignment: AlignmentDirectional.center,
              value: e,
              child: Text(
                e,
                style: widget.style ??
                    context.textTheme.bodyMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
          )
          .toList(),
      onChanged: onChanged,
    );
  }
}
