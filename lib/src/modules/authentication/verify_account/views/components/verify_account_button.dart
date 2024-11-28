import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../configs/route_config.dart";
import "../../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../profiles/complete_your_profile/views/complete_your_profile_screen.dart";

class VerifyAccountButton extends ConsumerWidget {
  const VerifyAccountButton({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: AppElevatedButton(
        text: "Verify Account",
        onPressed: () =>
            navigator.pushNamed(CompleteYourProfileScreen.routeName),
      ),
    );
  }
}
