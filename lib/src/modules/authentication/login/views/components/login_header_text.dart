import "../../../../../reuseable/utils/extensions/context.dart";
import "package:flutter/material.dart";

class LoginHeaderText extends StatelessWidget {
  const LoginHeaderText({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: Text(
        "Login",
        style: context.textTheme.displayMedium
            ?.copyWith(fontWeight: FontWeight.bold),
      ),
    );
  }
}
