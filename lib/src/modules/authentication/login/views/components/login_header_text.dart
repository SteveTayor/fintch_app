import "package:flutter/material.dart";

import "../../../../../reuseable/utils/extensions/context_extension.dart";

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
