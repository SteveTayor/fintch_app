import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../providers/personal_info_provider.dart";

class HowDidYouHearAnswer extends ConsumerWidget {
  const HowDidYouHearAnswer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(personalInfoProvider);

    if (provider.howDidYouHearOption == null ||
        provider.howDidYouHearOption == "From a friend" ||
        provider.howDidYouHearOption == "TradeLenda partner") {
      return const SizedBox.shrink();
    }

    return AnimatedOpacity(
      duration: Durations.long4,
      opacity: provider.answerOpacity,
      child: AppTextField(
        label: switch (provider.howDidYouHearOption) {
          "By referral" => "Referral code",
          "Social media" => "Social Media",
          "Community or influencers" => "Community or Influencers",
          _ => "",
        },
        hintText: switch (provider.howDidYouHearOption) {
          "By referral" => "Enter the referral's code",
          "Social media" => "Which social media?",
          "Community or influencers" => "Please specify",
          _ => "",
        },
        keyboardType: TextInputType.text,
        textInputAction: TextInputAction.next,
        controller: provider.answerCtrl,
      ),
    );
  }
}
