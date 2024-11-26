import "../verify_account_screen.dart";
import "package:flutter/material.dart";

import "code_text_field.dart";
import "header_description_and_divider.dart";
import "verify_account_button.dart";

class VerifyYourAccountBox extends StatelessWidget {
  const VerifyYourAccountBox({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFD9DBE9)),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: const Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            HeaderDescriptionAndDivider(),
            CodeTextField(),
            VerifyAccountButton(),
          ],
        ),
      ),
    );
  }
}
