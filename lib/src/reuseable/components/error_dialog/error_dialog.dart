import "package:flutter/material.dart";

import "components/error_icon.dart";
import "components/error_message.dart";
import "components/error_title.dart";
import "components/try_again_button.dart";

class ErrorDialog extends StatelessWidget {
  const ErrorDialog({
    required this.title,
    required this.message,
    super.key,
    this.onTryAgain,
  });

  final String title;
  final String message;
  final void Function()? onTryAgain;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const ErrorIcon(),
        ErrorTitle(title),
        ErrorMessage(message),
        TryAgainButton(onTryAgain),
      ],
    );
  }
}
