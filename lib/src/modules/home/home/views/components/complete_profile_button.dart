import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "../../../../../reuseable/components/buttons/app_text_button.dart";
import "../../providers/home_provider.dart";

class CompleteProfileButton extends ConsumerWidget {
  const CompleteProfileButton({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(homeProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Text(
              "Your profile is ${provider.userProfile?.profileProgress!}% "
              "complete",
            ),
          ),
          AppTextButton(
            text: "Complete Profile",
            onPressed: provider.onCompleteProfile,
          ),
        ],
      ),
    );
  }
}
