import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/buttons/app_text_button.dart";

class ResendVeirificationButton extends ConsumerWidget {
  const ResendVeirificationButton({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Center(
        child: AppTextButton(
          text: "Resend verification code",
          onPressed: () {},
        ),
      ),
    );
  }
}
