import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/utils/extensions/context_extension.dart";

class HeaderDescriptionAndDivider extends ConsumerWidget {
  const HeaderDescriptionAndDivider({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 32, bottom: 16),
          child: Text(
            "Verify Your Account",
            textAlign: TextAlign.center,
            style: context.textTheme.headlineLarge,
          ),
        ),
        const Text(
          "We've sent you a verification mail to complete your "
          "registration.",
          textAlign: TextAlign.center,
        ),
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 8),
          child: Divider(),
        ),
      ],
    );
  }
}
