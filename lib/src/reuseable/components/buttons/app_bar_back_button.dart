import "package:flutter/material.dart";

class AppBarBackButton extends StatelessWidget {
  const AppBarBackButton({
    this.alignment = Alignment.center,
    super.key,
    this.onBackPressed,
  });

  final Alignment alignment;
  final void Function()? onBackPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        left: 16,
      ),
      child: Align(
        alignment: alignment,
        child: DecoratedBox(
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFFD9DBE9)),
            borderRadius: BorderRadius.circular(5),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(5),
            onTap: onBackPressed ?? () => Navigator.of(context).pop(),
            child: const Padding(
              padding: EdgeInsets.fromLTRB(14, 8, 8, 8),
              child: Icon(Icons.arrow_back_ios),
            ),
          ),
        ),
      ),
    );
  }
}
